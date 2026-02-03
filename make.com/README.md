# Make.com Automation Setup

This guide explains how to set up Make.com automation to automatically write RSS feeds and ChatGPT-generated content to Google Sheets, and trigger push notifications.

## Overview

The automation consists of two main scenarios:
1. **RSS to Google Sheets**: Fetches RSS feeds and writes important items to Google Sheets
2. **ChatGPT Content to Google Sheets**: Generates content using ChatGPT and writes to Google Sheets
3. **New Row Notification**: Triggers push notifications when new rows are added

## Scenario 1: RSS Feed to Google Sheets

### Setup Steps

1. **Create a new scenario in Make.com**

2. **Add RSS Trigger**
   - Module: `RSS > Watch RSS Feed Items`
   - Configure:
     - RSS Feed URL: Your RSS feed URL
     - Limit: 10 (to get only recent items)
     - Filter: Only items from today

3. **Add Filter Module** (Optional but recommended)
   - Module: `Tools > Set Variables`
   - Filter items based on:
     - Keywords in title/description
     - Date (only today's items)
     - Category/tags

4. **Add Google Sheets Module**
   - Module: `Google Sheets > Add a Row`
   - Configure:
     - Spreadsheet: Your Google Sheet
     - Sheet: "RSS Feed" (or your sheet name)
     - Map fields:
       - `Title`: `{{1.title}}`
       - `Description`: `{{1.description}}`
       - `Link`: `{{1.link}}`
       - `Date`: `{{1.pubDate}}`
       - `Source`: `{{1.feedTitle}}`

5. **Add Webhook Module** (for push notifications)
   - Module: `HTTP > Make a Request`
   - Method: POST
   - URL: Your backend webhook URL (see below)
   - Body:
     ```json
     {
       "type": "rss_update",
       "title": "{{1.title}}",
       "message": "New RSS feed item added"
     }
     ```

### Schedule

- Set scenario to run every hour or as needed
- Use "Schedule" trigger to run at specific times

## Scenario 2: ChatGPT Content to Google Sheets

### Setup Steps

1. **Create a new scenario**

2. **Add Schedule Trigger**
   - Module: `Schedule > Schedule`
   - Frequency: Daily at a specific time (e.g., 9:00 AM)

3. **Add ChatGPT Module**
   - Module: `OpenAI > Create a Chat Completion`
   - Configure:
     - Model: `gpt-4` or `gpt-3.5-turbo`
     - Messages:
       ```json
       [
         {
           "role": "system",
           "content": "You are a content generator. Generate important daily content summaries."
         },
         {
           "role": "user",
           "content": "Generate today's most important content summary (max 500 words). Focus on the most relevant and impactful items."
         }
       ]
       ```
     - Max tokens: 500

4. **Add Data Processing Module**
   - Module: `Tools > Text parser`
   - Extract structured data from ChatGPT response

5. **Add Google Sheets Module**
   - Module: `Google Sheets > Add a Row`
   - Spreadsheet: Your Google Sheet
   - Sheet: "ChatGPT Content" (or your sheet name)
   - Map fields:
     - `Title`: Extracted title
     - `Content`: `{{3.choices[0].message.content}}`
     - `Date`: `{{formatDate(now; "YYYY-MM-DD")}}`
     - `Type`: "ChatGPT"

6. **Add Webhook Module** (for notifications)
   - Same as Scenario 1

## Scenario 3: New Row Notification Trigger

### Setup Steps

1. **Create a webhook endpoint** (on your backend or use Make.com's webhook)

2. **Add Google Sheets Trigger**
   - Module: `Google Sheets > Watch Rows`
   - Spreadsheet: Your Google Sheet
   - Sheet: All sheets or specific sheet
   - Trigger on: New row added

3. **Add Filter Module**
   - Only trigger for important items
   - Filter conditions:
     - Check if row contains specific keywords
     - Check if row is from today

4. **Add Firebase Cloud Messaging Module**
   - Module: `HTTP > Make a Request`
   - Method: POST
   - URL: `https://fcm.googleapis.com/v1/projects/YOUR_PROJECT_ID/messages:send`
   - Headers:
     - `Authorization`: `Bearer YOUR_ACCESS_TOKEN`
     - `Content-Type`: `application/json`
   - Body:
     ```json
     {
       "message": {
         "token": "USER_FCM_TOKEN",
         "notification": {
           "title": "{{2.title}}",
           "body": "{{2.description}}"
         },
         "data": {
           "type": "new_row",
           "sheet": "{{2.sheetName}}"
         }
       }
     }
     ```

## Important: Filtering Important Items

To ensure only the most important items are included:

1. **Use Filters**
   - Filter by keywords in title/description
   - Filter by date (only today)
   - Filter by category/tags
   - Filter by source quality

2. **Use ChatGPT for Filtering**
   - Send RSS items to ChatGPT
   - Ask: "Is this item important enough to include? (yes/no)"
   - Only proceed if ChatGPT says "yes"

3. **Use Scoring System**
   - Assign importance scores
   - Only include items above threshold

## Testing

1. Test each scenario individually
2. Verify data appears in Google Sheets
3. Test push notifications
4. Monitor for errors

## Monitoring

- Set up error notifications in Make.com
- Monitor scenario execution history
- Check Google Sheets for data quality
- Monitor push notification delivery

## Best Practices

1. **Rate Limiting**: Don't trigger too frequently
2. **Error Handling**: Add error handling modules
3. **Data Validation**: Validate data before writing to sheets
4. **Backup**: Keep backups of important data
5. **Security**: Use secure credentials and tokens

## Troubleshooting

- **No data in sheets**: Check Google Sheets API permissions
- **Notifications not working**: Verify FCM tokens and credentials
- **RSS feed errors**: Check feed URL and format
- **ChatGPT errors**: Check API key and rate limits

