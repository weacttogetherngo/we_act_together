import { Link } from 'react-router-dom';
import './Programs.css';
import contentData from '../data/content.json';
import imagesData from '../data/images.json';
import { getImagePath } from '../utils/imageLoader';

const Programs = ({ showAll = false }) => {
  const programs = showAll ? contentData.programs : contentData.programs.slice(0, 4);

  return (
    <section className="programs section">
      <div className="container">
        <div className="section-title">
          <h2>Our Programs</h2>
          <p>Integrated solutions for sustainable community development</p>
        </div>
        <div className="programs-grid">
          {programs.map((program) => (
            <div key={program.id} className="program-card card">
              <div className="program-image">
                <img
                  src={getImagePath(imagesData, 'programs', program.icon)}
                  alt={program.title}
                  onError={(e) => {
                    e.target.src = 'https://via.placeholder.com/400x250?text=' + encodeURIComponent(program.title);
                  }}
                />
                <div className="program-overlay"></div>
              </div>
              <div className="program-content">
                <h3 className="program-title">{program.title}</h3>
                <p className="program-description">{program.description}</p>
              </div>
            </div>
          ))}
        </div>
        {!showAll && (
          <div className="programs-cta">
            <Link to="/programs" className="btn btn-primary">
              View All Programs
            </Link>
          </div>
        )}
      </div>
    </section>
  );
};

export default Programs;

