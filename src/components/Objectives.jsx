import './Objectives.css';
import contentData from '../data/content.json';

const Objectives = () => {
  return (
    <section className="objectives section">
      <div className="container">
        <div className="section-title">
          <h2>Our Objectives</h2>
          <p>Comprehensive goals driving our mission for sustainable development</p>
        </div>
        <div className="objectives-grid">
          {contentData.objectives.map((objective, index) => (
            <div key={index} className="objective-card card">
              <div className="objective-number">{String(index + 1).padStart(2, '0')}</div>
              <p className="objective-text">{objective}</p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};

export default Objectives;

