# Plugin class
The heart of every plugin is the class deriving from one of the ManiVault base plugin classes (ViewPlugin, AnalysisPlugin, etc.). This class represents an opened instance of that specific plugin. An example plugin class derived from ViewPlugin is shown below:

```Cpp
class ExampleViewPlugin : public ViewPlugin
{
    Q_OBJECT
public:
    /**
     * Constructor
     * @param factory Pointer to the plugin factory
     */
    ExampleViewPlugin(const PluginFactory* factory) { }

    /** Destructor */
    ~ExampleViewPlugin() override = default;
    
    /** This function is called by the core after the view plugin has been created */
    void init() override { }
};
```

At minimum the plugin class consists of:
* A constructor, responsible for initializing the plugin members
* A destructor, responsible for correctly cleaning up data if the plugin is closed by the user
* An init() function, responsible for initializing the plugin after it has been added to the system

# Plugin factory
Factories create plugin and are used for setting up meta data, like names, supported data types, icons, links to README and documentation.

A bare-bone example looks like this:
```cpp
class ExampleViewPluginFactory : public ViewPluginFactory
{
    Q_INTERFACES(mv::plugin::ViewPluginFactory mv::plugin::PluginFactory)
    Q_OBJECT
    Q_PLUGIN_METADATA(IID   "studio.manivault.ExampleViewPlugin"
                      FILE  "PluginInfo.json")

public:

    /** Default constructor */
    ExampleViewPluginFactory();

    /** Creates an instance of the example view plugin */
    ViewPlugin* produce() override;

    /** Returns the data types that are supported by the example view plugin */
    mv::DataTypes supportedDataTypes() const override;

    /**
     * Get plugin trigger actions given \p datasets
     * @param datasets Vector of input datasets
     * @return Vector of plugin trigger actions
     */
    PluginTriggerActions getPluginTriggerActions(const mv::Datasets& datasets) const override;
};
```

# Plugin Config File

Each plugin must be accompanied by a config file, above called `PluginInfo.json`.
 This file contains meta data which is read at build time. 

Example for a Loader type plugin:
```json
{
    "name" : "Example Loader",
    "menuName" : "Example (.xmp)",
    "version" :  {
        "plugin" : "1.4",
        "core" : ["1.3"]
    },
    "type" : "Loader",
    "dependencies" : ["Points"]
}
```

Required fields:
- `name`: Name of the plugin
- `dependencies`: Documents runtime dependencies, other ManiVault (data) plugins

Optional:
- `type`: Plugin type, may be handled by CMake helper function `mv_handle_plugin_config` 
- `version::plugin`: Version of the plugin , is handled by CMake helper function `mv_handle_plugin_config` 
- `version::core`: Version(s) of the core that this plugin version has been tested against
- `menuName`: Entry in drop down menus [Only Loader and Writer types] 

The CMake helper function `mv_handle_plugin_config` may be used to automatically append plugin version and the version of the core that the plugin is built against to the plugin library file. When using this function, `version::plugin` becomes a required field as well.