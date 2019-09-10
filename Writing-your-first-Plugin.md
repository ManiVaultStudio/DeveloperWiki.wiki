In order to extend the functionality of the HDPS system, it is possible to write your own plug-ins and add them to the system. The first step to doing so would be to decide what kind of plug-in you want to write. There are five possible types of plug-ins:

## View Plugin
A View Plugin is specifically targeted at visualization of some data. Examples of such plugins would be:
* A scatter plot
* An image viewer
* A 3D volume viewer
* A chart or histogram

An example of how to write a View Plugin is given here: https://github.com/hdps/ExampleViewPlugin

## Analysis Plugin
An Analysis Plugin is used for controlled computations. These plugins have no direct visual output (although their output can be visualized with a View Plugin), but are purely concerned with transformation of input data or generation of new data. Examples of such plugins would be:
* Generating a t-SNE embedding from input data
* Computing clusters of data
* Generating random points
* Subsampling input data

An example of how to write an Analysis Plugin is given here: https://github.com/hdps/ExampleAnalysisPlugin

## Data Plug-in
## Loader Plug-in
## Writer Plug-in

