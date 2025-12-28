import './AboutSection.css';
import contentData from '../data/content.json';

const AboutSection = () => {
  return (
    <section className="about-section section">
      <div className="container">
        <div className="about-content">
          <div className="about-text">
            <div className="section-title" style={{ textAlign: 'left', marginBottom: '2rem' }}>
              <h2>About We Act Together</h2>
            </div>
            <div className="about-block">
              <h3 className="about-subtitle">Our Vision</h3>
              <p className="about-description">{contentData.vision}</p>
            </div>
            <div className="about-block">
              <h3 className="about-subtitle">Our Mission</h3>
              <p className="about-description">{contentData.mission}</p>
            </div>
          </div>
          <div className="about-stats">
            <div className="stat-card">
              <div className="stat-number">15+</div>
              <div className="stat-label">Objectives</div>
            </div>
            <div className="stat-card">
              <div className="stat-number">8</div>
              <div className="stat-label">Programs</div>
            </div>
            <div className="stat-card">
              <div className="stat-number">6</div>
              <div className="stat-label">Core Values</div>
            </div>
            <div className="stat-card">
              <div className="stat-number">100%</div>
              <div className="stat-label">Dedication</div>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
};

export default AboutSection;

