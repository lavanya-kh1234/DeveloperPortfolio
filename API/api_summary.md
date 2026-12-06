# API Interaction Summary

## 1. GitHub REST API

- API: https://api.github.com/users/lavanya-kh1234
- Method: GET
- Response Format: JSON
- Username: lavanya-kh1234
- Public Repositories: 10
- Followers: 0
- Following: 0
- Saved File: github_profile.json

## 2. JSONPlaceholder API

- API: https://jsonplaceholder.typicode.com/posts
- Method: GET
- Response Format: JSON
- Total Posts: 100
- Saved File: sample_posts.json

## 3. Tools Used

- curl: To fetch data from APIs.
- jq: To format, count and filter JSON data.
- Nano: To create documentation.

## 4. Learning Outcomes

- Understanding REST APIs and JSON.
- Fetching data using HTTP GET requests.
- Saving API responses into JSON files.
- Filtering and extracting information using jq.

## Conclusion

Both APIs were accessed successfully.
The responses were saved and processed using
Linux command-line tools.
## 5. What is a REST API?

A REST API allows two applications to communicate
over the internet using HTTP requests.
It allows clients to request data from a server,
often in JSON format.

## 6. HTTP Status Codes

- 200 OK: The request was successful.
- 404 Not Found: The requested resource does not exist
  or could not be found on the server.

## 7. jq Filter and Explanation

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

- cat: Reads the saved JSON file.
- | : Passes the output to the jq command.
- jq: Filters and processes JSON data.
- name:.name : Extracts the user's name.
- repos:.public_repos : Extracts the public repository count.
- followers:.followers : Extracts the follower count.
- joined:.created_at : Extracts the account creation date.

This filter creates a new JSON object containing
only the required information.

