import React from 'react';

export default function Home() {
  return (
    <div style={{ 
      padding: '20px', 
      fontFamily: 'system-ui, sans-serif',
      background: '#1a1a2e',
      color: 'white',
      minHeight: '100vh'
    }}>
      <h1 style={{ color: '#e94560' }}>RPI Playout Automation</h1>
      <p>System Status: Running</p>
      
      <div style={{ 
        display: 'grid', 
        gap: '20px', 
        marginTop: '20px',
        gridTemplateColumns: 'repeat(auto-fit, minmax(250px, 1fr))'
      }}>
        <div style={panelStyle}>
          <h2>OBS Control</h2>
          <p>Manage scenes and sources</p>
        </div>
        
        <div style={panelStyle}>
          <h2>CG Editor</h2>
          <p>Create and edit overlays</p>
        </div>
        
        <div style={panelStyle}>
          <h2>Playlist</h2>
          <p>Manage playout schedule</p>
        </div>
        
        <div style={panelStyle}>
          <h2>Settings</h2>
          <p>System configuration</p>
        </div>
      </div>
    </div>
  );
}

const panelStyle = {
  background: '#16213e',
  padding: '20px',
  borderRadius: '8px',
  border: '1px solid #0f3460'
};
