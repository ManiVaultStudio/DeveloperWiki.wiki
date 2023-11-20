# Dataset Creation
### Creating the data
Datasets can be added to the core by using the `addDataset<DatasetType>("DatasetType", "DatasetName")` function.

For example, to create a Points type dataset:
```Cpp
auto points = _core->addDataset<Points>("Points", "Dataset Name");
```
### Adding data to the dataset
We can then add data to the dataset by using the 'setData(Data, Number of Points, Number of Dimensions)` function.

For our points data, we can generate some 1000 random points, each with two dimensions and set that example data in the dataset:
```Cpp
// Create 2D example data by randomly generating 1000 points
std::default_random_engine generator;
std::uniform_real_distribution<float> distribution;

int numPoints = 1000;
int numDimensions = 2;

std::vector<float> exampleData;
for (int i = 0; i < numPoints * numDimensions; i++)
    exampleData.push_back(distribution(generator));

// Set the data in the dataset
points->setData(exampleData.data(), numPoints, numDimensions);
```

The `setData` function expects the data as a flat array in row-major order. The following matrix would therefore have to be fed in as [5, 2, 3, 1].
```
[5 2]
[3 1]
```

### Notifying the system of the dataset
In order for other plugins to get notified of that a new dataset has been added we need to send out a `notifyDatasetAdded` event.

```Cpp
// Notify the core system of the new data
events().notifyDatasetAdded(points);
```