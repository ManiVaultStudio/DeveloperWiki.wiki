Global events are used in ManiVault to inform plugins about dataset related changes.

Events about datasets can be received by registering in either of the following three ways:
* [Register for a specific data event on a specific dataset](https://github.com/ManiVaultStudio/PublicWiki/wiki/Dataset-Events#registering-data-events-on-a-specific-dataset)
* [Register for all data events](https://github.com/ManiVaultStudio/PublicWiki/wiki/Dataset-Events#registering-all-data-events)
* [Register for data events by data type](https://github.com/ManiVaultStudio/PublicWiki/wiki/Dataset-Events#registering-data-events-on-a-specific-dataset)

## Registering data events on a specific dataset
The easiest way to listen for events regarding a specific dataset is to connect to the signals emitted by this dataset. A list of all signals a dataset can emit can be found [below](https://github.com/ManiVaultStudio/PublicWiki/wiki/Dataset-Events#event-and-signal-overview).

An example for how to connect to such a signal is given below:
```Cpp
// Request a dataset with given GUID from the core and store it
Dataset<Points> pointDataset;
pointDataset = core()->requestDataset(datasetGuid); 

// Listen to changes in the data of dataset 'pointDataset', when its data changes, call onDataChange().
connect(&pointDataset, &Dataset<Points>::dataChanged, this, &ExamplePlugin::onDataChange);
```

## Registering all data events

Every [plugin class](https://github.com/ManiVaultStudio/PublicWiki/wiki/Writing-your-first-Plugin#setting-up-the-plugin) has access to a member variable called `_eventListener` which is defined in its base class. This [EventListener](https://github.com/ManiVaultStudio/core/blob/master/ManiVault/src/event/EventListener.h) can be used to register for any dataset events.

A plugin needs to specify which `mv::EventType` it wants to listen to. 
An example header of a view plugin is shown below with the callback function in which events are received:
```Cpp
using namespace mv::plugin;

class ExamplePlugin : public ViewPlugin
{
    ...
    void onDatasetEvent(mv::DatasetEvent* datasetEvent);
    ...
}
```
With the implementation:
```Cpp
#include <event/Event.h>

using namespace mv;

void ExamplePlugin::init()
{
    _eventListener.addSupportedEventType(static_cast<std::uint32_t>(EventType::DatasetDataChanged));
    _eventListener.addSupportedEventType(static_cast<std::uint32_t>(EventType::DatasetDataSelectionChanged);

    // React to dataset events from all data types, providing the callback function 'onDatasetEvent'
    _eventListener.registerDataEvent(std::bind(&ExamplePlugin::onDatasetEvent, this, std::placeholders::_1));

    // React to events from all data types
    _eventListener.registerDataEvent([this](DatasetEvent* dataEvent) {
        const auto& dataset = dataEvent->getDataset();
			
        if(dataset->getDataType() != mv::PointType)
            return

        switch (dataEvent->getType()) {
            case EventType::DatasetDataChanged:   [[fallthrough]];
            case EventType::DatasetDataSelectionChanged:   [[fallthrough]];
            break;
        }
    });

}

void onDatasetEvent(mv::DatasetEvent* datasetEvent)
{
    if (dataEvent->getType() == EventType::DatasetDataChanged)
    {
         // Handle data changed event
    }
}
```

## Registering data events by data type
The [EventListener](https://github.com/ManiVaultStudio/core/blob/master/ManiVault/src/event/EventListener.h) can also be used to register for dataset events from a particular type of data (such as point data).

An example header of a view plugin is shown below with the callback function in which events are received:
```Cpp
using namespace mv::plugin;

class ExamplePlugin : public ViewPlugin
{
    ...
    void onDatasetEvent(mv::DatasetEvent* datasetEvent);
    ...
}
```
With the implementation:
```Cpp
void ExamplePlugin::init()
{
    _eventListener.addSupportedEventType(static_cast<std::uint32_t>(EventType::DatasetDataChanged));
    _eventListener.addSupportedEventType(static_cast<std::uint32_t>(EventType::DatasetDataSelectionChanged);

    // React to dataset events from all point data, providing the callback function 'onDatasetEvent'
    _eventListener.registerDataEventByType(PointType, std::bind(&ExamplePlugin::onDatasetEvent, this, std::placeholders::_1));
}

void onDatasetEvent(mv::DatasetEvent* datasetEvent)
{
    // Handle event here
}
```

## Event and signal overview
As defined in [Event.h](https://github.com/ManiVaultStudio/core/blob/master/ManiVault/src/event/Event.h) and [DatasetPrivate.h](https://github.com/ManiVaultStudio/core/blob/master/ManiVault/src/DatasetPrivate.h), these are all dataset related events:

Event (global) | Dataset (individual) | Description 
:-------------------------:|:-------------------------:|:-------------------------:
N/A | `Dataset<DatasetImpl>::changed` | Signals that the pointer to the dataset changed
`DatasetDataChanged` | `Dataset<DatasetImpl>::dataChanged` | Signals that the dataset data changed
`DatasetDataDimensionsChanged` | `Dataset<DatasetImpl>::dataDimensionsChanged` | Signals that the dataset dimensions changed
`DatasetDataSelectionChanged` | `Dataset<DatasetImpl>::dataSelectionChanged` | Signals that the dataset selection changed
`DatasetAboutToBeRemoved` | `Dataset<DatasetImpl>::aboutToBeRemoved` | Signals that the dataset is about to be removed
`DatasetRemoved` | `Dataset<DatasetImpl>::removed` | Signals that the dataset has been removed
N/A | `Dataset<DatasetImpl>::guiNameChanged`  | Signals that the dataset GUI name changed
`DatasetChildAdded` | `Dataset<DatasetImpl>::childAdded` | Signals that a dataset child is added
`DatasetChildRemoved` | `Dataset<DatasetImpl>::childRemoved` | Signals that a dataset child was removed
`DatasetLocked` | N/A | Signals that a dataset child is now locked
`DatasetUnlocked` | N/A | Signals that a dataset child is now unlocked