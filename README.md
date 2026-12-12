# OcclupanID-service
OcclupanID-service is a Java / Spring Boot based backend that holds the trained neural network model from the repository [OcclupanID](https://github.com/mtheory7/OcclupanID) <= this repository's documentation will state which occlupanid are currently supported. OcclupanID-service is currently deployed to AWS Lambda to be used by a simple [frontend](https://github.com/mtheory7/occlupanid-ui).

[OcclupanID](https://thespecial314.com/) <= live frontend/website that uses this backend

Genus/species names come from the amazing [HORG - The Holotypic Occlupanid Research Group](https://www.horg.com/horg/)

This backend's main functionality is to provide an endpoint that accepts an image (multipart/form-data) of an occlupanid to classify by genus/species. It returns the most likely candidates in descending order based on the model's prediction. Some [example images](https://github.com/mtheory7/OcclupanID/tree/main/trainingData/data_resized) can be found in the data used to train the model itself.

### Endpoint `/predict` - `POST`
This endpoint accepts a multipart/form-data request parameter "image" to classify by genus/species.

Note: Although the frontend that currently uses this endpoint only sends an image of size 224x224px, this endpoint can accept any sized image and square-center-crops the image before classifying.

Example JSON response on successful call
```json
{
    "topClass": "AspericardisLehmeri",
    "confidence": 0.49524614214897156,
    "inferenceTimeMs": 202,
    "topCandidates": [
        {
            "className": "AspericardisLehmeri",
            "probability": 0.49524614214897156
        },
        {
            "className": "AdmordorsumGrongingensis",
            "probability": 0.24611254036426544
        },
        {
            "className": "PalpatophoraUtiliformisGrandis",
            "probability": 0.07780474424362183
        }
    ]
}
```

### Endpoint `/modelVersion` - `GET`

Returns the current neural network model filename

Example: deeplearning4jOcclupanidModel1.4.1.zip

### Endpoint `/health` - `GET`

Returns 200 HTTP response and "OK" to signal successful startup/run