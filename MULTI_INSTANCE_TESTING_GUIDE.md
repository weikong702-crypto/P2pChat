# P2P Chat Multi-Instance Testing Guide

This guide explains how to test the complete functionality of P2P Chat by running multiple instances with different ports.

## Why Test with Multiple Instances?

Testing with multiple instances allows you to:
- Verify peer-to-peer connectivity between nodes
- Test message routing across the network
- Validate file transfer functionality between different instances
- Check private chat features between users on different nodes
- Test the resilience of the network when nodes join or leave

## Tools Provided

1. **start_multiple_instances.bat** - A batch file that makes it easy to start multiple P2P Chat instances with different ports
2. **test_multi_instance.bat** - A helper script that provides commands and test scenarios

## Getting Started

### Step 1: Run the Multi-Instance Launcher

Double-click on `start_multiple_instances.bat` to open the launcher.

You will see a menu with options:
```
=======================================================
P2P Chat - Multiple Instance Launcher
=======================================================
Choose an option:
1. Start 2 instances (ports 8080 and 8081)
2. Start 3 instances (ports 8080, 8081, 8082)
3. Start 4 instances (ports 8080-8083)
4. Custom number of instances
5. Show help
```

### Step 2: Choose Number of Instances

Select the number of instances you want to start. For basic testing, 2 instances are sufficient.

For more comprehensive testing, consider starting 3 or more instances.

### Alternative: Start Single Instance with Specific Port

You can also start a single instance with a specific port by running:
```
start_multiple_instances.bat [port]
```

Example:
```
start_multiple_instances.bat 9000  (starts one instance on port 9000)
```

## Testing Complete Functionality

### Basic Connectivity Test

1. Start 2 instances using `start_multiple_instances.bat`

2. In the first instance (port 8080), use the connect command:
   ```
   connect localhost:8081
   ```

3. In the second instance (port 8081), confirm the connection:
   ```
   status
   ```
   You should see the first instance listed as a connected peer.

4. Send a test message from either instance:
   ```
   send Hello from instance 1!
   ```
   The message should appear in both instances.

### File Transfer Test

1. Ensure at least 2 instances are running and connected

2. In one instance, use the file transfer command to send a file to another peer

3. Verify the file is received successfully in the other instance

### Private Chat Test

1. Start at least 2 instances

2. Connect the instances together

3. In one instance, initiate a private chat with another node

4. Send messages back and forth to test private communication

### Network Resilience Test

1. Start 3 or more instances and connect them in a network

2. Send messages to verify they are routed properly through the network

3. Close one instance and observe how the network adapts

4. Restart the closed instance and see if it can rejoin the network

## Advanced Testing Scenarios

### Chain Network Test

1. Start 4 instances (ports 8080, 8081, 8082, 8083)

2. Create a chain topology:
   - Instance 8080 connects to 8081
   - Instance 8081 connects to 8082
   - Instance 8082 connects to 8083

3. Send a message from instance 8080 and verify it reaches instance 8083

### Star Network Test

1. Start 4 instances (ports 8080, 8081, 8082, 8083)

2. Create a star topology where all instances connect to 8080

3. Send messages between non-central nodes and verify routing works

## Troubleshooting

If you encounter issues during testing:

1. **Connection Refused Error**
   - Ensure the instance you're trying to connect to is running
   - Check that you're using the correct port number

2. **Messages Not Being Delivered**
   - Verify all instances are properly connected
   - Check the network topology to ensure there's a path between sender and receiver

3. **File Transfer Fails**
   - Ensure the file path is correct
   - Check that you have sufficient disk space
   - Verify network connectivity between instances

## Viewing Logs

Check the console output of each instance for diagnostic information.
You can also review the application logs for more detailed information about network activity.

## Conclusion

Testing with multiple instances is crucial to verify the complete functionality of the P2P Chat application.
By following this guide, you can systematically test all core features and ensure the application works as expected in a distributed environment.

For more detailed information about the P2P Chat application, please refer to the main README.md file and other documentation in the project.