🪐 Planetary Citizenship NFT Contract

Overview

The Planetary Citizenship NFT Contract is a Clarity smart contract that allows users to mint, own, transfer, and burn unique NFTs representing citizenship to planets and moons within our solar system. Each NFT symbolizes an individual's citizenship to a celestial body — for example, “Citizen of Mars” or “Resident of Europa.”

This contract demonstrates NFT minting logic, metadata storage, ownership tracking, and data mapping, making it an ideal project for learning and experimenting with non-fungible tokens on the Stacks blockchain.

🌍 Key Features

NFT Minting – Users can mint a new NFT representing citizenship to any valid planet or moon.

Metadata Storage – Each NFT stores details such as:

Planet name

Citizen name

Date of citizenship (recorded as block-height)

Planet Population Tracking – Keeps count of the total number of citizens for each celestial body.

Ownership Functions – Supports NFT ownership queries, transfers, and burns.

Validation Logic – Only recognized planets and moons are allowed for citizenship.

Read-only Queries – Retrieve token metadata, owners, population counts, and last minted token ID.

🧩 Contract Components
1. Token Definition
(define-non-fungible-token planetary-citizenship uint)


Defines the NFT where each token is uniquely identified by a uint.

2. Key Data Structures

token-metadata: Stores information about each NFT (planet name, citizen name, citizenship date).

planet-citizen-count: Maps each planet/moon to its total citizen count.

last-token-id: Keeps track of the most recently minted token ID.

3. Core Public Functions
Function	Description
mint-citizenship	Mints a new NFT for a valid planet or moon.
transfer	Allows the NFT owner to transfer citizenship to another principal.
burn	Lets the token owner renounce citizenship (burn the NFT).
4. Read-Only Functions
Function	Description
get-token-metadata	Returns the metadata associated with a specific NFT.
get-owner	Retrieves the principal address that owns a given NFT.
get-planet-population	Returns the number of citizens for a given planet/moon.
get-last-token-id	Retrieves the latest minted token ID.
get-token-uri	Provides a placeholder IPFS link for marketplaces.
🌌 Supported Celestial Bodies

Planets: Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uranus, Neptune
Moons: Moon, Phobos, Deimos, Io, Europa, Ganymede, Callisto, Titan, Enceladus, Rhea, Titania, Oberon, Triton

Only these names are accepted during minting to ensure authenticity and prevent invalid entries.

🔐 Error Codes
Code	Meaning
u100	Action restricted to contract owner only.
u101	Caller is not the token owner.
u102	Token already exists.
u103	Token not found.
u104	Invalid planet or moon name.
⚙️ Example Usage

Mint Citizenship

(contract-call? .planetary-citizenship mint-citizenship "Mars" "Elon Musk")


Check Metadata

(contract-call? .planetary-citizenship get-token-metadata u1)


Transfer NFT

(contract-call? .planetary-citizenship transfer u1 tx-sender 'SP2C2...Recipient)


Burn NFT

(contract-call? .planetary-citizenship burn u1)

📦 Deployment Notes

Deploy using the Stacks CLI or Clarinet development environment.

Ensure to configure wallet and network settings before deployment.

Replace ipfs://planetary-citizenship/{id} in get-token-uri with your real IPFS metadata URI if integrating with marketplaces.

🧠 Learning Value

This contract is an excellent learning resource for:

Understanding NFT standards on Stacks

Managing state and data maps

Implementing read-only and public functions

Using Clarity assertions and error handling

📝 License

This project is open-sourced under the MIT License.