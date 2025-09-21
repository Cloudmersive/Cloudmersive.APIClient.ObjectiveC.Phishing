Remove-Item –path ./client –recurse

Invoke-WebRequest -Uri 'https://api.cloudmersive.com/phishing/v1/swagger.json' -OutFile '.\phishing-api-swagger.json'
(Get-Content .\phishing-api-swagger.json).replace('localhost', "api.cloudmersive.com") | Set-Content .\phishing-api-swagger.json
(Get-Content .\phishing-api-swagger.json).replace('"http"', '"https"') | Set-Content .\phishing-api-swagger.json

& java -jar swagger-codegen-cli.jar generate -i .\phishing-api-swagger.json -l objc -o client -c packageconfig.json
(Get-Content ./client/CloudmersivePhishingApiClient.podspec).replace('CloudmersivePhishingApiClient/**/*.{m,h}', "client/CloudmersivePhishingApiClient/**/*.{m,h}") | Set-Content ./client/CloudmersivePhishingApiClient.podspec
(Get-Content ./client/CloudmersivePhishingApiClient.podspec).replace('CloudmersivePhishingApiClient/**/*.h', "client/CloudmersivePhishingApiClient/**/*.h") | Set-Content ./client/CloudmersivePhishingApiClient.podspec