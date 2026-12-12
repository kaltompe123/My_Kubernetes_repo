for j in {1..10}; do  
    for i in {1..1000}; do  
        curl -s -o /dev/null -w "%{http_code}\n" http://a0a2db0dfe4474ed8b4c5e9a57583a15-1360647762.us-east-1.elb.amazonaws.com/ &  
    done  
    wait  # Wait for all background curl processes to finish before next iteration
done


http://a0a2db0dfe4474ed8b4c5e9a57583a15-1360647762.us-east-1.elb.amazonaws.com/