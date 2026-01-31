import React from 'react';

const KPICard = ({ title, value, icon: Icon, color }) => {
  const colorMap = {
    blue: 'bg-blue-100 text-blue-600',
    green: 'bg-green-100 text-green-600',
    red: 'bg-red-100 text-red-600',
    purple: 'bg-purple-100 text-purple-600',
    orange: 'bg-orange-100 text-orange-600',
  };

  return (
    <div className="bg-white p-6 rounded-xl shadow-sm border border-gray-100 flex items-center justify-between">
      <div>
        <p className="text-gray-500 text-sm font-medium">{title}</p>
        <h3 className="text-2xl font-bold text-gray-800 mt-1">{value}</h3>
      </div>
      {Icon && (
        <div className={`p-3 rounded-full ${colorMap[color] || colorMap.blue}`}>
          <Icon size={24} />
        </div>
      )}
    </div>
  );
};

export default KPICard;
