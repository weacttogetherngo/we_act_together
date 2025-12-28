import ProgramsComponent from '../components/Programs';
import contentData from '../data/content.json';

const Programs = () => {
  return (
    <div style={{ paddingTop: '80px' }}>
      <section className="section" style={{ background: 'var(--bg-primary)' }}>
        <div className="container">
          <div className="section-title">
            <h2>All Programs</h2>
            <p>Comprehensive initiatives addressing multiple development challenges</p>
          </div>
        </div>
      </section>
      <ProgramsComponent showAll={true} />
    </div>
  );
};

export default Programs;

