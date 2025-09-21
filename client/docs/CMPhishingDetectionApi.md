# CMPhishingDetectionApi

All URIs are relative to *https://localhost*

Method | HTTP request | Description
------------- | ------------- | -------------
[**phishingDetectEmailAdvancedPost**](CMPhishingDetectionApi.md#phishingdetectemailadvancedpost) | **POST** /phishing/detect/email/advanced | Perform advanced AI phishing detection and classification against input email.  Analyzes input email as well as embedded URLs with AI deep learning to detect phishing, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.
[**phishingDetectFileAdvancedPost**](CMPhishingDetectionApi.md#phishingdetectfileadvancedpost) | **POST** /phishing/detect/file/advanced | Perform advanced AI phishing detection and classification against input text string.  Analyzes input content as well as embedded URLs with AI deep learning to detect phishing, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.
[**phishingDetectFilePost**](CMPhishingDetectionApi.md#phishingdetectfilepost) | **POST** /phishing/detect/file | Perform AI phishing detection and classification on an input image or document (PDF or DOCX).  Analyzes input content as well as embedded URLs with AI deep learnign to detect phishing and other unsafe content.  Uses 100-125 API calls depending on model selected.
[**phishingDetectTextStringAdvancedPost**](CMPhishingDetectionApi.md#phishingdetecttextstringadvancedpost) | **POST** /phishing/detect/text-string/advanced | Perform advanced AI phishing detection and classification against input text string.  Analyzes input content as well as embedded URLs with AI deep learnign to detect spam, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.


# **phishingDetectEmailAdvancedPost**
```objc
-(NSURLSessionTask*) phishingDetectEmailAdvancedPostWithBody: (CMAdvancedEmailDetectionRequest*) body
        completionHandler: (void (^)(CMPhishingDetectionEmailAdvancedResponse* output, NSError* error)) handler;
```

Perform advanced AI phishing detection and classification against input email.  Analyzes input email as well as embedded URLs with AI deep learning to detect phishing, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.

### Example 
```objc
CMDefaultConfiguration *apiConfig = [CMDefaultConfiguration sharedConfig];

// Configure API key authorization: (authentication scheme: Apikey)
[apiConfig setApiKey:@"YOUR_API_KEY" forApiKeyIdentifier:@"Apikey"];
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//[apiConfig setApiKeyPrefix:@"Bearer" forApiKeyIdentifier:@"Apikey"];


CMAdvancedEmailDetectionRequest* body = [[CMAdvancedEmailDetectionRequest alloc] init]; // Phishing detection request (optional)

CMPhishingDetectionApi*apiInstance = [[CMPhishingDetectionApi alloc] init];

// Perform advanced AI phishing detection and classification against input email.  Analyzes input email as well as embedded URLs with AI deep learning to detect phishing, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.
[apiInstance phishingDetectEmailAdvancedPostWithBody:body
          completionHandler: ^(CMPhishingDetectionEmailAdvancedResponse* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling CMPhishingDetectionApi->phishingDetectEmailAdvancedPost: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | [**CMAdvancedEmailDetectionRequest***](CMAdvancedEmailDetectionRequest.md)| Phishing detection request | [optional] 

### Return type

[**CMPhishingDetectionEmailAdvancedResponse***](CMPhishingDetectionEmailAdvancedResponse.md)

### Authorization

[Apikey](../README.md#Apikey)

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/_*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **phishingDetectFileAdvancedPost**
```objc
-(NSURLSessionTask*) phishingDetectFileAdvancedPostWithModel: (NSString*) model
    inputFile: (NSURL*) inputFile
        completionHandler: (void (^)(CMPhishingDetectionAdvancedResponse* output, NSError* error)) handler;
```

Perform advanced AI phishing detection and classification against input text string.  Analyzes input content as well as embedded URLs with AI deep learning to detect phishing, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.

### Example 
```objc
CMDefaultConfiguration *apiConfig = [CMDefaultConfiguration sharedConfig];

// Configure API key authorization: (authentication scheme: Apikey)
[apiConfig setApiKey:@"YOUR_API_KEY" forApiKeyIdentifier:@"Apikey"];
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//[apiConfig setApiKeyPrefix:@"Bearer" forApiKeyIdentifier:@"Apikey"];


NSString* model = @"Advanced"; //  (optional) (default to Advanced)
NSURL* inputFile = [NSURL fileURLWithPath:@"/path/to/file.txt"]; //  (optional)

CMPhishingDetectionApi*apiInstance = [[CMPhishingDetectionApi alloc] init];

// Perform advanced AI phishing detection and classification against input text string.  Analyzes input content as well as embedded URLs with AI deep learning to detect phishing, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.
[apiInstance phishingDetectFileAdvancedPostWithModel:model
              inputFile:inputFile
          completionHandler: ^(CMPhishingDetectionAdvancedResponse* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling CMPhishingDetectionApi->phishingDetectFileAdvancedPost: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **model** | **NSString***|  | [optional] [default to Advanced]
 **inputFile** | **NSURL***|  | [optional] 

### Return type

[**CMPhishingDetectionAdvancedResponse***](CMPhishingDetectionAdvancedResponse.md)

### Authorization

[Apikey](../README.md#Apikey)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **phishingDetectFilePost**
```objc
-(NSURLSessionTask*) phishingDetectFilePostWithModel: (NSString*) model
    inputFile: (NSURL*) inputFile
        completionHandler: (void (^)(CMPhishingDetectionResponse* output, NSError* error)) handler;
```

Perform AI phishing detection and classification on an input image or document (PDF or DOCX).  Analyzes input content as well as embedded URLs with AI deep learnign to detect phishing and other unsafe content.  Uses 100-125 API calls depending on model selected.

### Example 
```objc
CMDefaultConfiguration *apiConfig = [CMDefaultConfiguration sharedConfig];

// Configure API key authorization: (authentication scheme: Apikey)
[apiConfig setApiKey:@"YOUR_API_KEY" forApiKeyIdentifier:@"Apikey"];
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//[apiConfig setApiKeyPrefix:@"Bearer" forApiKeyIdentifier:@"Apikey"];


NSString* model = @"Advanced"; // Model to use; default setting is Advanced (optional) (default to Advanced)
NSURL* inputFile = [NSURL fileURLWithPath:@"/path/to/file.txt"]; //  (optional)

CMPhishingDetectionApi*apiInstance = [[CMPhishingDetectionApi alloc] init];

// Perform AI phishing detection and classification on an input image or document (PDF or DOCX).  Analyzes input content as well as embedded URLs with AI deep learnign to detect phishing and other unsafe content.  Uses 100-125 API calls depending on model selected.
[apiInstance phishingDetectFilePostWithModel:model
              inputFile:inputFile
          completionHandler: ^(CMPhishingDetectionResponse* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling CMPhishingDetectionApi->phishingDetectFilePost: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **model** | **NSString***| Model to use; default setting is Advanced | [optional] [default to Advanced]
 **inputFile** | **NSURL***|  | [optional] 

### Return type

[**CMPhishingDetectionResponse***](CMPhishingDetectionResponse.md)

### Authorization

[Apikey](../README.md#Apikey)

### HTTP request headers

 - **Content-Type**: multipart/form-data
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **phishingDetectTextStringAdvancedPost**
```objc
-(NSURLSessionTask*) phishingDetectTextStringAdvancedPostWithBody: (CMPhishingDetectionAdvancedRequest*) body
        completionHandler: (void (^)(CMPhishingDetectionAdvancedResponse* output, NSError* error)) handler;
```

Perform advanced AI phishing detection and classification against input text string.  Analyzes input content as well as embedded URLs with AI deep learnign to detect spam, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.

### Example 
```objc
CMDefaultConfiguration *apiConfig = [CMDefaultConfiguration sharedConfig];

// Configure API key authorization: (authentication scheme: Apikey)
[apiConfig setApiKey:@"YOUR_API_KEY" forApiKeyIdentifier:@"Apikey"];
// Uncomment below to setup prefix (e.g. Bearer) for API key, if needed
//[apiConfig setApiKeyPrefix:@"Bearer" forApiKeyIdentifier:@"Apikey"];


CMPhishingDetectionAdvancedRequest* body = [[CMPhishingDetectionAdvancedRequest alloc] init]; // Phishing detection request (optional)

CMPhishingDetectionApi*apiInstance = [[CMPhishingDetectionApi alloc] init];

// Perform advanced AI phishing detection and classification against input text string.  Analyzes input content as well as embedded URLs with AI deep learnign to detect spam, phishing and other unsafe content.  Uses 25-100 API calls depending on model selected.
[apiInstance phishingDetectTextStringAdvancedPostWithBody:body
          completionHandler: ^(CMPhishingDetectionAdvancedResponse* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling CMPhishingDetectionApi->phishingDetectTextStringAdvancedPost: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **body** | [**CMPhishingDetectionAdvancedRequest***](CMPhishingDetectionAdvancedRequest.md)| Phishing detection request | [optional] 

### Return type

[**CMPhishingDetectionAdvancedResponse***](CMPhishingDetectionAdvancedResponse.md)

### Authorization

[Apikey](../README.md#Apikey)

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/_*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

