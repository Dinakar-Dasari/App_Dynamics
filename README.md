# App_Dynamics

**First commit**
### Boogstrap the nodes
1. By default, kubelet fails to start if swap is detected on the node.   
       ```
       sudo swapoff -a 
       ``` 
2. Enable IP forwarding:    
       ```
          ssnet.ipv4.ip_forward = 1
       ```    