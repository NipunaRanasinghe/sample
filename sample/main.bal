import ballerina/ai;
import ballerina/http;
import ballerinax/rabbitmq;

listener ai:Listener chatAgentListener = new (listenOn = check http:getDefaultListener());

service /ai\-agent on chatAgentListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check aiAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}

listener rabbitmq:Listener rabbitmqListener = new ("localhost", 5672);

@rabbitmq:ServiceConfig {queueName: "myQueue"}
service rabbitmq:Service on rabbitmqListener {
    remote function onMessage(rabbitmq:AnydataMessage message) returns error? {
        do {
        } on fail error err {
            // handle error
            return error("unhandled error", err);
        }
    }

}

