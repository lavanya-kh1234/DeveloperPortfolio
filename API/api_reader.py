import json

# Read GitHub profile data
with open("API/github_profile.json", "r") as file:
    profile = json.load(file)

print("GITHUB PROFILE INFORMATION")
print("Username:", profile["login"])
print("Name:", profile["name"])
print("Public Repositories:", profile["public_repos"])
print("Followers:", profile["followers"])
print("Following:", profile["following"])

# Read sample posts
with open("API/sample_posts.json", "r") as file:
    posts = json.load(file)

print("\nTOTAL POSTS:", len(posts))

print("\nFIRST FIVE POST TITLES")

for post in posts[:5]:
    print(post["id"], "-", post["title"])

