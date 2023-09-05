# Dataset Creation

# Dataset Removal

# Receiving dataset events
Events about datasets can be received by registering either for being notified about particular dataset events or about every event that happens.



* Register for a specific data event on a specific dataset
* Register for all data events
* Register for data events by data type

### Registering for data events by data type
Every [plugin class](https://github.com/ManiVaultStudio/PublicWiki/wiki/Writing-your-first-Plugin#setting-up-the-plugin) has access to a member variable called `_eventListener` which is defined in its base class. This [EventListener]() can be used to register for dataset events from a particular type of data (such as point data).

An example header of a view plugin is shown below with the callback function in which events are received:
```Cpp
using namespace mv::plugin;

class TestPlugin : public ViewPlugin
{
    ...
    void onDatasetEvent(mv::DatasetEvent* datasetEvent);
    ...
}
```
With the implementation:
```Cpp
void TestPlugin::init()
{
    // Register for dataset events from all point data, providing the callback function 'onDatasetEvent'
    _eventListener.registerDataEventByType(PointType, std::bind(&TestPlugin::onDatasetEvent, this, std::placeholders::_1));
}

void onDatasetEvent(mv::DatasetEvent* datasetEvent)
{
    // Handle event here
}
```