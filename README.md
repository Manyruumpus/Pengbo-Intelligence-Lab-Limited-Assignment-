# My Reproduction & Extension Log: Deforestation Estimation via PPI

**System:**  
Windows 11 + Docker Desktop with WSL2  
Conda env: deforestation_project (Python 3.9.x)


## Reproduction Steps

1. `conda create -n deforestation_project python=3.9 -y`
2. `conda activate deforestation_project`
3. `pip install numpy pandas tqdm scipy matplotlib scikit-learn statsmodels ipykernel jupyter notebook gdown black seaborn numba`
4. `git clone https://github.com/aangelopoulos/ppi_py.git`
5. `cd ppi_py`
6. Launched notebook and solved all module errors (`pip install ...` as needed)
7. Ran `examples/forest.ipynb` to full completion; replicated all results and plots.
8. Created Dockerfile (see repo); built with:
   `docker build -t deforestation_ppi .`
9. Ran container and analysis in Docker:
   `docker run -p 8888:8888 -v "${PWD}:/app" deforestation_ppi`
10. All results matched native run.

## Analysis of My Extension (Docker)
Containerization allows any team member to run *exactly* the same workflow, ensuring reproducibility, no “works on my machine” issues, and easy future deployment (cloud/hpc).

## Screenshots

![alt text](<screenshots/Screenshot 2025-09-07 034049.png>)
 Installation module execution cell output 
![](<screenshots/Screenshot 2025-09-07 033951.png>) 
 Import Execution Cell output 
![](<screenshots/Screenshot 2025-09-07 034130.png>) 
 Plot Execution Cell output

## Suggested Future Steps
- Fine-tune on new geographies.
- Connect PPI workflow to live satellite data APIs.
- Build dashboard for continuous monitoring.

