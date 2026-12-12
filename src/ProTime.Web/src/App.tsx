
import { useEffect, useState } from 'react';
import './App.css';

interface Customer {
  id: number;
  name: string;
  industry: string;
  email: string;
  isActive: boolean;
}

function App() {
  const [customers, setCustomers] = useState<Customer[]>([]);
  const [status, setStatus] = useState('Connecting');
  const [error, setError] = useState('');

  const apiUrl = import.meta.env.VITE_API_URL;

  useEffect(() => {
    fetch(`${apiUrl}/api/customers`)
      .then((response) => {
        if (!response.ok) {
          throw new Error(`API returned ${response.status}`);
        }

        return response.json();
      })
      .then((data) => {
        setCustomers(data);
        setStatus('Connected');
      })
      .catch((err) => {
        setStatus('Unavailable');
        setError(err.message);
      });
  }, [apiUrl]);

  return (
    <div className="dashboard">
      <aside className="sidebar">
        <h2>ProTime</h2>
        <p>Management Portal</p>

        <nav>
          <div>Dashboard</div>
          <div>Customers</div>
          <div>Projects</div>
          <div>Timesheets</div>
          <div>Invoices</div>
          <div>Reports</div>
        </nav>
      </aside>

      <main className="content">
        <h1>Business Overview</h1>
        <p>Professional Services Automation Platform</p>

        <section className="metrics">
          <article>
            <span>Total Customers</span>
            <h2>{customers.length}</h2>
          </article>

          <article>
            <span>Active Customers</span>
            <h2>
              {customers.filter(c => c.isActive).length}
            </h2>
          </article>

          <article>
            <span>API Status</span>
            <h2 className={status === 'Connected'
              ? 'healthy'
              : 'unhealthy'}>
              {status}
            </h2>
          </article>
        </section>

        {error && <p className="error">{error}</p>}

        <section className="customer-table">
          <h2>Customers</h2>

          <table>
            <thead>
              <tr>
                <th>Name</th>
                <th>Industry</th>
                <th>Email</th>
                <th>Status</th>
              </tr>
            </thead>

            <tbody>
              {customers.map(customer => (
                <tr key={customer.id}>
                  <td>{customer.name}</td>
                  <td>{customer.industry}</td>
                  <td>{customer.email}</td>
                  <td>
                    {customer.isActive ? 'Active' : 'Inactive'}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </section>
      </main>
    </div>
  );
}

export default App;
