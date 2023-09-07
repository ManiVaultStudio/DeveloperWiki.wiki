# Receiving dataset events
Events about datasets can be received by registering either for being notified about particular dataset events or about every event that happens.



* [Register for a specific data event on a specific dataset](https://github.com/ManiVaultStudio/PublicWiki/wiki/Dataset-Events/_edit#registering-for-data-events-on-a-specific-dataset)
* [Register for all data events](https://github.com/ManiVaultStudio/PublicWiki/wiki/Dataset-Events#registering-for-all-data-events)
* [Register for data events by data type](https://github.com/ManiVaultStudio/PublicWiki/wiki/Dataset-Events/_edit#registering-for-data-events-on-a-specific-dataset)

### Registering for data events on a specific dataset
The easiest way to listen for events regarding a specific dataset is to connect to the signals emitted by this dataset. Datasets can emit the following signals:

Signal Type | Description | Signature
:-------------------------:|:-------------------------:|:-------------------------:
Dataset Changed | Signals that the pointer to the dataset changed | `Dataset<DatasetImpl>::changed`
Dataset About To Be Removed | Signals that the dataset is about to be removed | `Dataset<DatasetImpl>::aboutToBeRemoved`
Dataset Removed | Signals that the dataset has been removed | `Dataset<DatasetImpl>::removed`
Dataset Data Changed | Signals that the dataset data changed | `Dataset<DatasetImpl>::dataChanged`
Dataset Data Dimensions Changed| Signals that the dataset dimensions changed | `Dataset<DatasetImpl>::dataDimensionsChanged`
Dataset Selection Changed | Signals that the dataset selection changed | `Dataset<DatasetImpl>::dataSelectionChanged`
Dataset GUI Name Changed | Signals that the dataset GUI name changed | `Dataset<DatasetImpl>::guiNameChanged`
Dataset Child Added | Signals that a dataset child is added | `Dataset<DatasetImpl>::childAdded`
Dataset Child Removed | Signals that a dataset child was removed | `Dataset<DatasetImpl>::childRemoved`

An example for how to connect to such a signal is given below:
```Cpp
// Request a dataset with given GUID from the core and store it
Dataset<Points> pointDataset;
pointDataset = core()->requestDataset(datasetGuid); 

// Listen to changes in the data of dataset 'pointDataset', when its data changes, call onDataChange().
connect(&pointDataset, &Dataset<Points>::dataChanged, this, &ExamplePlugin::onDataChange);
```

### Registering for all data events
Every [plugin class](https://github.com/ManiVaultStudio/PublicWiki/wiki/Writing-your-first-Plugin#setting-up-the-plugin) has access to a member variable called `_eventListener` which is defined in its base class. This [EventListener]() can be used to register for any dataset events.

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
    // Register for dataset events from all point data, providing the callback function 'onDatasetEvent'
    _eventListener.registerDataEvent(std::bind(&ExamplePlugin::onDatasetEvent, this, std::placeholders::_1));
}

void onDatasetEvent(mv::DatasetEvent* datasetEvent)
{
    if (dataEvent->getType() == EventType::DatasetDataChanged)
    {
         // Handle data changed event
    }
}
```

### Registering for data events by data type
The [EventListener]() can also be used to register for dataset events from a particular type of data (such as point data).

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
    // Register for dataset events from all point data, providing the callback function 'onDatasetEvent'
    _eventListener.registerDataEventByType(PointType, std::bind(&ExamplePlugin::onDatasetEvent, this, std::placeholders::_1));
}

void onDatasetEvent(mv::DatasetEvent* datasetEvent)
{
    // Handle event here
}
```