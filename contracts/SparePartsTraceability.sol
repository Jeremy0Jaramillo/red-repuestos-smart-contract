// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

/// @title SparePartsTraceability
/// @notice Registro de repuestos y eventos; documentos permanecen fuera de cadena.
contract SparePartsTraceability {
    address public owner;
    mapping(address => bool) public authorized;

    struct Part {
        string serialNumber;
        string description;
        address registeredBy;
        uint256 registeredAt;
        bytes32 evidenceHash;
        bool exists;
        bool active;
    }
    struct TraceEvent {
        string eventType;
        string location;
        address actor;
        uint256 timestamp;
        bytes32 evidenceHash;
    }

    mapping(bytes32 => Part) private parts;
    mapping(bytes32 => TraceEvent[]) private histories;

    event ParticipantAuthorizationChanged(address indexed participant, bool authorized);
    event PartRegistered(bytes32 indexed partId, string serialNumber, address indexed actor);
    event TraceabilityEventRecorded(bytes32 indexed partId, string eventType, address indexed actor, bytes32 evidenceHash);
    event PartStatusChanged(bytes32 indexed partId, bool active, address indexed actor);

    modifier onlyOwner() { require(msg.sender == owner, "Only owner"); _; }
    modifier onlyAuthorized() { require(authorized[msg.sender], "Not authorized"); _; }

    constructor() {
        owner = msg.sender;
        authorized[msg.sender] = true;
        emit ParticipantAuthorizationChanged(msg.sender, true);
    }

    function setParticipantAuthorization(address participant, bool status) external onlyOwner {
        require(participant != address(0), "Invalid address");
        authorized[participant] = status;
        emit ParticipantAuthorizationChanged(participant, status);
    }

    function registerPart(bytes32 partId, string calldata serialNumber, string calldata description, bytes32 evidenceHash)
        external onlyAuthorized
    {
        require(partId != bytes32(0), "Invalid part ID");
        require(!parts[partId].exists, "Part already registered");
        require(bytes(serialNumber).length > 0, "Serial required");
        parts[partId] = Part(serialNumber, description, msg.sender, block.timestamp, evidenceHash, true, true);
        histories[partId].push(TraceEvent("REGISTRATION", "", msg.sender, block.timestamp, evidenceHash));
        emit PartRegistered(partId, serialNumber, msg.sender);
    }

    function recordEvent(bytes32 partId, string calldata eventType, string calldata location, bytes32 evidenceHash)
        external onlyAuthorized
    {
        require(parts[partId].exists, "Unknown part");
        require(parts[partId].active, "Part inactive");
        require(bytes(eventType).length > 0, "Event type required");
        histories[partId].push(TraceEvent(eventType, location, msg.sender, block.timestamp, evidenceHash));
        emit TraceabilityEventRecorded(partId, eventType, msg.sender, evidenceHash);
    }

    function setPartStatus(bytes32 partId, bool status) external onlyAuthorized {
        require(parts[partId].exists, "Unknown part");
        parts[partId].active = status;
        emit PartStatusChanged(partId, status, msg.sender);
    }

    function getPart(bytes32 partId) external view returns (Part memory) {
        require(parts[partId].exists, "Unknown part");
        return parts[partId];
    }
    function getHistoryCount(bytes32 partId) external view returns (uint256) {
        require(parts[partId].exists, "Unknown part");
        return histories[partId].length;
    }
    function getHistoryEvent(bytes32 partId, uint256 index) external view returns (TraceEvent memory) {
        require(parts[partId].exists, "Unknown part");
        require(index < histories[partId].length, "Index out of bounds");
        return histories[partId][index];
    }
}
