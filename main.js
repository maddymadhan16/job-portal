// main.js — shared utilities for JobHunt

function createJobCard(job) {
  const skillTags = job.skills.map(s => `<span class="skill-tag">${s}</span>`).join('');
  return `
    <div class="job-card">
      <div class="job-header">
        <div>
          <h3 class="job-title">${job.title}</h3>
          <p class="job-company">🏢 ${job.company}</p>
        </div>
        <span class="type-badge type-${job.type.toLowerCase().replace(' ','-')}">${job.type}</span>
      </div>
      <div class="job-meta">
        <span>📍 ${job.location}</span>
        <span>💼 ${job.experience}</span>
        <span>💰 ${job.salary}</span>
      </div>
      <div class="skill-tags">${skillTags}</div>
      <div class="job-footer">
        <span class="job-posted">🕐 ${job.posted}</span>
        <button class="btn-apply" onclick="applyJob(${job.id})">Apply Now</button>
      </div>
    </div>`;
}

function applyJob(jobId) {
  const user = JSON.parse(localStorage.getItem('jp_user') || 'null');
  if (!user) {
    alert('Please login to apply for jobs.');
    window.location.href = 'login.html';
    return;
  }
  const job = jobsData.find(j => j.id === jobId);
  if (!job) return;

  const key  = `jp_apps_${user.email}`;
  const apps = JSON.parse(localStorage.getItem(key) || '[]');
  if (apps.find(a => a.jobId === jobId)) {
    alert('You have already applied for this job!');
    return;
  }
  apps.push({
    jobId: job.id,
    jobTitle: job.title,
    company: job.company,
    location: job.location,
    status: 'Pending',
    appliedOn: new Date().toLocaleDateString('en-IN', { day:'2-digit', month:'short', year:'numeric' })
  });
  localStorage.setItem(key, JSON.stringify(apps));
  showToast(`✅ Applied to "${job.title}" at ${job.company}!`);
}

function updateAuthLink() {
  const user = JSON.parse(localStorage.getItem('jp_user') || 'null');
  const link = document.getElementById('auth-link');
  if (!link) return;
  if (user) {
    link.textContent = `👤 ${user.name.split(' ')[0]}`;
    link.href = '#';
    link.onclick = () => {
      if (confirm('Logout?')) {
        localStorage.removeItem('jp_user');
        window.location.href = 'index.html';
      }
    };
  }
}

function showToast(message) {
  const toast = document.createElement('div');
  toast.className = 'toast';
  toast.textContent = message;
  document.body.appendChild(toast);
  setTimeout(() => toast.classList.add('show'), 10);
  setTimeout(() => { toast.classList.remove('show'); setTimeout(() => toast.remove(), 300); }, 3000);
}
