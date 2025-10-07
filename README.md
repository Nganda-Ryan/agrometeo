# AgroMeteo - Salesforce Weather Platform

## Project Overview

A Salesforce-based weather monitoring platform developed for AgroCam and MeteoCam to support Cameroon's agricultural program. The platform enables farmers to access real-time weather predictions for better crop planning and increased agricultural productivity.

## Key Features

- **Multi-level Geographic Selection**: Country → Region → City cascading filters
- **Smart Data Caching**: Weather data refresh based on configurable delay threshold
- **Real-time Weather Integration**: Integration with WeatherStack API
- **Bilingual Support**: French and English interface
- **Automated Data Processing**: Batch job for initial Cameroon cities data population

## Technical Stack

- **Platform**: Salesforce (Lightning Web Components)
- **Language**: Apex, JavaScript, HTML, CSS
- **API Integration**: WeatherStack REST API
- **Data Model**: Custom Objects (Country, Region, City, Weather Data)
- **Architecture**: MVC pattern with Custom Settings for configuration

## Components

### Apex Classes
- `NL_CamerFetchDataBatch` - Batch class for initial weather data population
- `NL_WeatherServiceCtrl` - Controller for weather data retrieval and caching logic
- Test classes with >75% coverage

### Lightning Web Components
1. **Weather Search Component** - Interactive location selector with conditional rendering
2. **Weather Display Component** - Visual weather information dashboard

## Configuration

- **Custom Profile**: AgroCam (cloned from System Admin)
- **Custom App**: AgroMeteo
- **Custom Setting**: NL_Settings with delay configuration (NL_Delay)
- **Data Import**: CSV-based world cities database

## Use Case

Farmers select their location (Country → Region → City) to view:
- Current temperature
- Weather conditions with icon
- Pressure and precipitation data
- Observation time

Data is cached and refreshed based on the configured delay to optimize API usage.

## Naming Conventions

- Apex Classes: `NL_ClassName`
- Controllers: `NL_ClassNameCtrl`
- Test Classes: `NL_ClassName_Test`
- Custom Objects: `NL_ObjectName__c`
- Custom Fields: `NL_FieldName__c`

---

**Developed as part of Cameroon's agricultural youth empowerment initiative**