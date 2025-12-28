import { Link } from 'react-router-dom';
import './Hero.css';
import contentData from '../data/content.json';

const Hero = () => {
  return (
    <section className="hero">
      <div className="hero-background">
        <div className="hero-overlay"></div>
      </div>
      <div className="container">
        <div className="hero-content">
          <div className="hero-text">
            <h1 className="hero-title">
              <span className="title-primary">We Act</span>
              <span className="title-secondary">Together</span>
            </h1>
            <p className="hero-tagline">{contentData.organization.tagline}</p>
            <p className="hero-description">
              {contentData.mission}
            </p>
            <div className="hero-buttons">
              <Link to="/about" className="btn btn-primary">
                Learn More
              </Link>
              <Link to="/contact" className="btn btn-outline">
                Get Involved
              </Link>
            </div>
          </div>
          <div className="hero-image">
            <div className="hero-icon">
              <svg viewBox="0 0 200 200" fill="none" xmlns="http://www.w3.org/2000/svg">
                <circle cx="100" cy="100" r="90" stroke="var(--color-primary)" strokeWidth="4" fill="none" opacity="0.3"/>
                <circle cx="100" cy="70" r="15" fill="var(--color-primary)"/>
                <path d="M100 85 L70 130 L130 130 Z" fill="var(--color-primary)"/>
                <circle cx="70" cy="100" r="12" fill="var(--color-secondary)"/>
                <circle cx="130" cy="100" r="12" fill="var(--color-secondary)"/>
              </svg>
            </div>
          </div>
        </div>
      </div>
      <div className="hero-scroll">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor">
          <polyline points="6 9 12 15 18 9"/>
        </svg>
      </div>
    </section>
  );
};

export default Hero;

