# frozen_string_literal: true

require 'net/http'
require 'json'

def notify_release(url, title, subtitle = nil, image_url = nil, release_note = nil, download_link = nil)
  # --- Main execution ---
  request_body = prepare_request_body(title, subtitle, image_url, release_note, download_link)
  send_http_request(url, request_body)
end

private
def prepare_request_body(title, subtitle = nil, image_url = nil, release_note = nil, download_link = nil)
  {
    "cardsV2": [
      {
        "card": {
          "header": {
            "title": title,
            "subtitle": subtitle,
            "imageUrl": image_url,
            "imageType": "CIRCLE"
          },
          "sections": [
            {
              "widgets": [
                {
                  "textParagraph": {
                    "text": release_note
                  }
                },
                {
                  "buttonList": {
                    "buttons": [
                      {
                        "text": "<font color=#92C458>Download</>",
                        "onClick": {
                          "openLink": {
                            "url": download_link
                          }
                        }
                      }
                    ]
                  }
                }
              ]
            }
          ]

        }
      }
    ],
  }.to_json
end

private
def send_http_request(url, request_body)
  uri = URI(url)

  # Create a new POST request
  request = Net::HTTP::Post.new(uri)

  # Set the request headers
  request['Content-Type'] = 'application/json'

  # Set the request body
  request.body = request_body

  # Send the request and get the response
  response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
    http.request(request)
  end

  # Handle the response
  if response.is_a?(Net::HTTPSuccess)
    puts "Response code: #{response.code}"
    puts "Response body: #{response.body}"
  else
    puts "Response body: #{response.body}"
    puts "Error: #{response.code}"
  end
end
