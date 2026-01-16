import React, { useState, useEffect } from 'react';
import './App.css';
import EmployeeList from './components/EmployeeList';

const App = () => {
  const [employees, setEmployees] = useState([]);
  const [searchTerm, setSearchTerm] = useState('');

  // Fetching employee data from the API
  useEffect(() => {
    const fetchData = async () => {
      try {
        const response = await fetch('http://127.0.0.1:8500/rest/employees/get');
        const data = await response.json();
        setEmployees(data.DATA); 
      } catch (error) {
        console.error('Error fetching data:', error);
      }
    };
    fetchData();
  }, []);

  // Filter employees based on search term
  const filteredEmployees = employees.filter((employee) =>
    employee[1].toLowerCase().includes(searchTerm.toLowerCase()) || 
    employee[2].toLowerCase().includes(searchTerm.toLowerCase()) || 
    employee[3].toLowerCase().includes(searchTerm.toLowerCase())   
  );

  return (
    <div className="App">
      <h1>Team Directory</h1>
      <h2>Employee Directory</h2>
      
      {/* Search bar */}
      <input
        type="text"
        placeholder="Search employees..."
        value={searchTerm}
        onChange={(e) => setSearchTerm(e.target.value)}
        className="search-bar"
      />
      
      {/* Employee list */}
      <EmployeeList employees={filteredEmployees} />
    </div>
  );
};

export default App;
