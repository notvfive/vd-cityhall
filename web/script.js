class CityHallUI {
    constructor() {
        this.isOpen = false;
        this.jobs = {};
        this.init();
    }

    init() {
        this.setupEventListeners();
        this.setupNUIListeners();
    }

    setupEventListeners() {
        document.getElementById('closeBtn').addEventListener('click', () => {
            this.close();
        });

        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && this.isOpen) {
                this.close();
            }
        });

        document.getElementById('app').addEventListener('click', (e) => {
            if (e.target.id === 'app') {
                this.close();
            }
        });
    }

    setupNUIListeners() {
        window.addEventListener('message', (event) => {
            const data = event.data;
            
            switch (data.type) {
                case 'openCityHall':
                    this.open(data.jobs);
                    break;
                case 'closeCityHall':
                    this.close();
                    break;
                case 'updateJobs':
                    this.updateJobs(data.jobs);
                    break;
            }
        });
    }

    open(jobs = {}) {
        this.isOpen = true;
        this.jobs = jobs;
        
        const appContainer = document.getElementById('app');
        appContainer.classList.add('active');
        document.body.classList.add('ui-active');
        document.body.style.overflow = 'hidden';
        
        this.renderJobs();
        
        document.getElementById('closeBtn').focus();
        
        setTimeout(() => {
            document.querySelector('.cityhall-modal').classList.add('success-animation');
        }, 100);
    }

    close() {
        if (!this.isOpen) return;
        
        this.isOpen = false;
        
        const appContainer = document.getElementById('app');
        appContainer.classList.remove('active');
        document.body.classList.remove('ui-active');
        document.body.style.overflow = 'auto';
        
        fetch(`https://vd-cityhall/closeCityHall`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({})
        }).catch(() => {
            console.log('NUI Close callback failed');
        });
    }

    updateJobs(jobs) {
        this.jobs = jobs;
        this.renderJobs();
    }

    renderJobs() {
        const jobsGrid = document.getElementById('jobsGrid');
        
        if (Object.keys(this.jobs).length === 0) {
            jobsGrid.innerHTML = `
                <div class="no-jobs">
                    <div class="no-jobs-icon">
                        <i class="fas fa-briefcase"></i>
                    </div>
                    <h3>No Jobs Available</h3>
                    <p>There are currently no government positions available. Please check back later.</p>
                </div>
            `;
            return;
        }

        jobsGrid.innerHTML = '';
        
        Object.entries(this.jobs).forEach(([jobKey, jobData]) => {
            const jobCard = this.createJobCard(jobKey, jobData);
            jobsGrid.appendChild(jobCard);
        });
    }

    createJobCard(jobKey, jobData) {
        const card = document.createElement('div');
        card.className = 'job-card';
        
        card.innerHTML = `
            <div class="job-header">
                <div class="job-icon">
                    <i class="${jobData.icon || 'fas fa-briefcase'}"></i>
                </div>
                <div class="job-title">
                    <h4>${jobData.label || jobKey}</h4>
                    <span class="job-grade">Grade ${jobData.grade || 0}</span>
                </div>
            </div>
            <div class="job-description">
                ${jobData.description || 'No description available.'}
            </div>
            <button class="apply-btn" data-job="${jobKey}">
                <i class="fas fa-paper-plane"></i>
                Apply for Position
            </button>
        `;

        const applyBtn = card.querySelector('.apply-btn');
        applyBtn.addEventListener('click', () => {
            this.applyForJob(jobKey, jobData);
        });

        return card;
    }

    applyForJob(jobKey, jobData) {
        const applyBtn = document.querySelector(`[data-job="${jobKey}"]`);
        const originalText = applyBtn.innerHTML;
        
        applyBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Applying...';
        applyBtn.disabled = true;
        
        fetch(`https://vd-cityhall/applyForJob`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                job: jobKey,
                jobData: jobData
            })
        }).catch(() => {
            console.log('NUI Apply callback failed');
        });
        
        // Simulate processing time, You can keep this here if you want or just remove if you want to.
        setTimeout(() => {
            applyBtn.innerHTML = '<i class="fas fa-check"></i> Applied!';
            applyBtn.classList.add('success-animation');
            
            setTimeout(() => {
                applyBtn.innerHTML = originalText;
                applyBtn.disabled = false;
                applyBtn.classList.remove('success-animation');
            }, 2000);
        }, 1000);
    }

}

document.addEventListener('DOMContentLoaded', () => {
    window.cityHallUI = new CityHallUI();
});