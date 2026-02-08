A comprehensive blockchain-based system for ranking and evaluating eco-friendly transport networks. GreenMove leverages the Stacks blockchain to create a transparent, immutable index of sustainable logistics providers based on carbon footprint, energy efficiency, and environmental impact metrics.

## 🎯 Project Overview

GreenMove addresses the critical need for transparent sustainability tracking in the logistics and transportation industry. By creating a decentralized ranking system, we enable:

- **Transparent Sustainability Metrics**: Immutable records of carbon footprint and energy efficiency
- **Incentivized Green Practices**: Reward systems for sustainable transport networks
- **Comprehensive Evaluation**: Multi-dimensional scoring including renewable energy usage, route optimization, and fleet efficiency
- **Public Accountability**: Open access to sustainability rankings and performance data

## 🚀 Key Features

### Core Functionality
- **Transport Network Registration**: Register logistics networks with comprehensive sustainability metrics
- **Real-time Scoring**: Dynamic calculation of sustainability scores (0-1000 points)
- **Multi-dimensional Rankings**: Evaluate networks based on:
  - Carbon footprint (tons CO2/year)
  - Energy efficiency (0-100%)
  - Renewable energy usage (0-100%)
  - Route optimization scores (0-100%)
  - Fleet size and efficiency

### Advanced Features
- **Green Rating System**: 1-5 star ratings based on sustainability performance
- **Category-based Rankings**: Specialized rankings by transport type (bus, rail, bike, electric, hybrid)
- **Evaluation System**: Community-driven evaluations and feedback
- **Reward Tracking**: Green points, carbon credits, and efficiency bonuses
- **Administrative Controls**: Network activation/deactivation and fee management

## 📊 Sustainability Scoring Algorithm

The GreenMove scoring system uses a comprehensive algorithm that considers multiple sustainability factors:

### Score Components (Total: 1000 points)
1. **Carbon Score** (300 points max): Lower carbon footprint = higher score
2. **Energy Efficiency** (300 points max): Higher efficiency percentage = higher score
3. **Renewable Energy** (200 points max): Higher renewable energy usage = higher score
4. **Route Optimization** (200 points max): Better route planning = higher score
5. **Fleet Efficiency Bonus** (50 points): Optimal fleet size (10-500 vehicles)

### Green Rating Conversion
- 🌟🌟🌟🌟🌟 (5 Stars): 800-1000 points
- 🌟🌟🌟🌟 (4 Stars): 600-799 points
- 🌟🌟🌟 (3 Stars): 400-599 points
- 🌟🌟 (2 Stars): 200-399 points
- 🌟 (1 Star): 0-199 points

## 🛠 Technical Architecture

### Smart Contract Structure
- **Transport Networks Map**: Core network data storage
- **Network Scores Map**: Dynamic scoring and ranking data
- **Evaluation History**: Community feedback and assessment tracking
- **Network Categories**: Classification by transport type and service level
- **Sustainability Rewards**: Incentive tracking system

### Data Validation
- Maximum carbon footprint: 10,000 tons CO2/year
- Energy efficiency range: 0-100%
- Renewable energy range: 0-100%
- Route optimization range: 0-100%
- Vehicle count range: 1-10,000 vehicles

## 🔧 Installation and Setup

### Prerequisites
- [Clarinet CLI](https://docs.hiro.so/clarinet) installed
- Node.js and npm for testing
- Stacks wallet for blockchain interaction

### Quick Start
```bash
# Clone or navigate to the project
cd greenmove

# Check contract syntax
clarinet check

# Install testing dependencies
npm install

# Run tests
npm test
```

## 📖 Smart Contract API

### Public Functions

#### `register-transport-network`
Register a new transport network with sustainability metrics.
```clarity
(register-transport-network 
  name 
  carbon-footprint 
  energy-efficiency 
  renewable-energy 
  route-optimization 
  vehicle-count 
  transport-type 
  coverage-area 
  service-level)
```

#### `update-network-metrics`
Update existing network's sustainability metrics (owner only).
```clarity
(update-network-metrics 
  network-id 
  carbon-footprint 
  energy-efficiency 
  renewable-energy 
  route-optimization 
  vehicle-count)
```

#### `submit-evaluation`
Submit community evaluation for a transport network.
```clarity
(submit-evaluation 
  network-id 
  carbon-impact 
  efficiency-rating 
  sustainability-notes)
```

### Read-Only Functions

#### `get-network-info`
Retrieve comprehensive network information.
```clarity
(get-network-info network-id)
```

#### `get-network-scores`
Get current sustainability scores and rankings.
```clarity
(get-network-scores network-id)
```

#### `get-network-statistics`
View overall system statistics.
```clarity
(get-network-statistics)
```

## 🌱 Use Cases

### For Transport Companies
- **Transparency**: Publicly verifiable sustainability credentials
- **Competitive Advantage**: Higher rankings attract environmentally conscious clients
- **Improvement Tracking**: Monitor progress over time with immutable records
- **Reward Access**: Earn green points and carbon credits for sustainable practices

### For Logistics Clients
- **Informed Decisions**: Choose transport partners based on verified sustainability data
- **ESG Compliance**: Meet environmental, social, and governance requirements
- **Impact Tracking**: Monitor the environmental impact of logistics choices
- **Community Engagement**: Participate in network evaluations and feedback

### For Environmental Organizations
- **Industry Monitoring**: Track sustainability trends across the logistics sector
- **Policy Development**: Use data to inform environmental policy recommendations
- **Public Awareness**: Promote sustainable transportation choices through transparent rankings
- **Research Support**: Access comprehensive data for environmental impact studies

## 🔒 Security Features

- **Owner-only Updates**: Network metrics can only be updated by registered owners
- **Input Validation**: Comprehensive validation of all sustainability metrics
- **Admin Controls**: Administrative functions for system management
- **Immutable History**: Permanent record of all evaluations and updates

## 🚀 Future Enhancements

- **Integration with IoT Sensors**: Real-time carbon emission monitoring
- **Machine Learning Rankings**: AI-powered sustainability predictions
- **Cross-chain Compatibility**: Multi-blockchain sustainability tracking
- **Carbon Offset Marketplace**: Direct trading of carbon credits earned
- **Mobile Application**: User-friendly interface for network discovery and evaluation

## 🤝 Contributing

We welcome contributions to improve GreenMove! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch
3. Implement your changes with proper testing
4. Submit a pull request with detailed description
5. Ensure all tests pass and contract validation succeeds

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Contact

For questions, suggestions, or partnerships, please reach out:
- GitHub Issues: Report bugs and feature requests
- Community Forum: Join discussions about sustainable logistics
- Twitter: Follow @GreenMoveIndex for updates

## 🎖 Acknowledgments

- Stacks blockchain for providing the decentralized infrastructure
- Clarinet team for excellent development tools
- Environmental organizations inspiring sustainable transportation initiatives
- Open source community for continuous improvement and support

---

**Together, we're building a more sustainable future for logistics and transportation! 🌍🚛💚**