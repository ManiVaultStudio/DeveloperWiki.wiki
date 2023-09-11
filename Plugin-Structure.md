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
