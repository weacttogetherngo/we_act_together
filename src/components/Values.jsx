import './Values.css';
import contentData from '../data/content.json';

const Values = () => {
  return (
    <section className="values section">
      <div className="container">
        <div className="section-title">
          <h2>Our Core Values</h2>
          <p>The principles that guide everything we do</p>
        </div>
        <div className="values-grid">
          {contentData.values.map((value, index) => (
            <div key={index} className="value-card card">
              <div className="value-icon">
                <div className="icon-circle">
                  {index + 1}
                </div>
              </div>
              <h3 className="value-title">{value.title}</h3>
              <p className="value-description">{value.description}</p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};

export default Values;

