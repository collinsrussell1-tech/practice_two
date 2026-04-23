require 'net/http'
require 'json'

def fetch_github_repos(username)
  url = URI("https://api.github.com/users/#{username}/repos")
  
  request = Net::HTTP::Get.new(url)
  request["Accept"] = "application/vnd.github.v3+json"
  
  response = Net::HTTP.start(url.hostname, url.port, use_ssl: true) do |http|
    http.request(request)
  end
  
  repos = JSON.parse(response.body)
  
  repos.each do |repo|
    puts "Repo: #{repo["name"]}, Stars: #{repo["stargazers_count"]}, Language: #{repo["language"]}"
  end
end

fetch_github_repos("collinsrussell1-tech")