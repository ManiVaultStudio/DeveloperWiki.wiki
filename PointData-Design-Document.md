# Requirements
### Functional
Data backend support:
1. Dense contiguous storage
2. Sparse storage (CSR)
3. Disk-backed chunked storage (TensorStore)
### Non-functional

# API Design
## Basic API
### Scalar access
#### Proposed signature
```Cpp
float valueAt(size_t row, size_t col) const;
```
#### Example usage
```Cpp
float x = dataset.valueAt(1, 3);
```
### Row access
#### Proposed signature
```Cpp
std::vector<float> row(size_t row) const;
```
### Column access
#### Proposed signature
```Cpp
std::vector<float> column(size_t col) const;
```
### Subset creation
#### Proposed signature
```Cpp
View selectRows(std::vector<std::size_t> rows) const
View selectColumns(std::vector<std::size_t> cols) const
View select(std::vector<std::size_t> rows, std::vector<std::size_t> cols) const
```
#### Example usage
```Cpp
auto cells = dataset.selectRows(cellIndices);
auto genes = dataset.selectColumns(geneIndices);
auto subset = dataset.select(cellIndices, geneIndices);
```
## Advanced API
