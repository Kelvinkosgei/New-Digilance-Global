const { useState, useEffect } = React;

const projects = [
    { id: 1, title: 'Enterprise SaaS Dashboard', category: 'web', categoryLabel: 'Web Dev & UI/UX', img: 'assets/images/portfolio_web_1773915990067.png' },
    { id: 2, title: 'Fintech Banking Application', category: 'mobile', categoryLabel: 'Mobile App', img: 'assets/images/portfolio_app_1773915894397.png' },
    { id: 3, title: 'Logistics Command Center', category: 'automation', categoryLabel: 'Automation & AI', img: 'assets/images/portfolio_automation_1773916141832.png' },
    { id: 4, title: 'E-Commerce Retail Platform', category: 'web', categoryLabel: 'Web Dev', img: 'assets/images/Client1.jpg' },
    { id: 5, title: 'Smart Home IoT Control App', category: 'mobile', categoryLabel: 'Mobile App', img: 'assets/images/Client2.jpg' },
    { id: 6, title: 'HR Management Suite automation', category: 'automation', categoryLabel: 'Automation & AI', img: 'assets/images/Client3.png' }
];

const PortfolioGallery = () => {
    const [filter, setFilter] = useState('all');
    const [fade, setFade] = useState('fade-in');

    const filteredProjects = projects.filter(p => filter === 'all' || p.category === filter);

    const handleFilter = (cat) => {
        setFade('fade-out');
        setTimeout(() => {
            setFilter(cat);
            setFade('fade-in');
        }, 300);
    };

    return (
        <div className="react-portfolio-container" style={{transition: '0.4s'}}>
            <div className="portfolio-filters" style={{display: 'flex', justifyContent: 'center', gap: '8px', marginBottom: '2.5rem', flexWrap: 'wrap'}}>
                <button className={`filter-btn btn ${filter === 'all' ? 'btn-primary' : 'btn-outline'}`} onClick={() => handleFilter('all')}>All Projects</button>
                <button className={`filter-btn btn ${filter === 'web' ? 'btn-primary' : 'btn-outline'}`} onClick={() => handleFilter('web')}>Web Dev</button>
                <button className={`filter-btn btn ${filter === 'mobile' ? 'btn-primary' : 'btn-outline'}`} onClick={() => handleFilter('mobile')}>Mobile Apps</button>
                <button className={`filter-btn btn ${filter === 'automation' ? 'btn-primary' : 'btn-outline'}`} onClick={() => handleFilter('automation')}>Automation</button>
            </div>

            <div className={`portfolio-grid text-left ${fade}`}>
                {filteredProjects.map((project, index) => (
                    <div key={project.id} className="portfolio-card" style={{animation: 'fadeUp 0.6s ease-out forwards', animationDelay: `${index * 50}ms`, opacity: 0, transform: 'translateY(20px)'}}>
                        <div className="portfolio-img" style={{maxHeight:'250px', overflow:'hidden', borderRadius:'12px 12px 0 0'}}>
                            <img src={project.img} alt={project.title} loading="lazy" style={{width:'100%', height:'100%', objectFit:'cover', filter: 'brightness(0.85)'}} />
                        </div>
                        <div className="portfolio-info" style={{padding: '1.5rem', background:'var(--glass-bg)'}}>
                            <span className="portfolio-category" style={{color: 'var(--primary-color)', fontSize:'0.85rem', fontWeight:'600', textTransform:'uppercase', letterSpacing:'1px'}}>{project.categoryLabel}</span>
                            <h3 className="portfolio-title" style={{fontSize: '1.4rem', marginTop: '0.5rem', marginBottom:'0', color: 'var(--text-primary)'}}>{project.title}</h3>
                        </div>
                    </div>
                ))}
            </div>
            
            <style jsx>{`
                .fade-in { opacity: 1; transition: opacity 0.3s; }
                .fade-out { opacity: 0.2; transition: opacity 0.3s; }
                @keyframes fadeUp {
                    to { opacity: 1; transform: translateY(0); }
                }
                .filter-btn { padding: 8px 16px; font-size: 0.9rem; margin-bottom: 5px; }
            `}</style>
        </div>
    );
};

const domContainer = document.querySelector('#react-portfolio-root');
if (domContainer) {
    const root = ReactDOM.createRoot(domContainer);
    root.render(<PortfolioGallery />);
}
