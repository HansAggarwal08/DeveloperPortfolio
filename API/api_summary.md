
# API Interaction Summary

## 1. What is a REST API?

A REST API is a way for different software applications to communicate with each other over the internet using HTTP methods. It allows applications to request and exchange data in formats such as JSON. REST APIs make it easier for developers to access information and services from other systems.

## 2. HTTP Status Codes

- **200 OK:** Indicates that the request was successful and the server returned the requested data.
- **404 Not Found:** Indicates that the requested resource could not be found on the server.

## 3. jq Filter Used

Command:

`cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

Explanation:

- `cat API/github_profile.json` reads the saved GitHub profile JSON file.
- `|` passes the output to the next command.
- `jq` processes and extracts data from JSON.
- `.name` extracts the GitHub display name.
- `.public_repos` extracts the number of public repositories.
- `.followers` extracts the number of followers.
- `.created_at` extracts the account creation date.

## 4. API Endpoints Used

- GitHub API: `https://api.github.com/users/HansAggarwal08`
- JSONPlaceholder API: `https://jsonplaceholder.typicode.com/posts`

The GitHub API provided my public profile information, while JSONPlaceholder returned 100 sample posts.
