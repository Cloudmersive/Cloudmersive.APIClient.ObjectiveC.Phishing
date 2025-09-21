# CMPhishingDetectionEmailAdvancedResponse

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**cleanResult** | **NSNumber*** | True if the result is not phishing (clean), and false otherwise | [optional] 
**phishingRiskLevel** | **NSNumber*** | Overall phishing risk level between 0.0 and 1.0 | [optional] 
**spamRiskLevel** | **NSNumber*** | Overall phishing spam level between 0.0 and 1.0 | [optional] 
**containsLowReputationSender** | **NSNumber*** | True if the input email is from a low reputation sender | [optional] 
**containsPhishing** | **NSNumber*** | True if the input email contains phishing threat risks, false otherwise | [optional] 
**containsSpam** | **NSNumber*** | True if the email contains phishing threat risks, false otherwise | [optional] 
**containsUnsolicitedSales** | **NSNumber*** | True if the input email contains unsolicited sales, false otherwise | [optional] 
**containsPromotionalContent** | **NSNumber*** | True if the input email contains promotional content, false otherwise | [optional] 
**containsPhishingAttempt** | **NSNumber*** | True if the input email contains a phishing attempt, false otherwise | [optional] 
**analysisRationale** | **NSString*** | Rationale for why the conclusion was formed | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


