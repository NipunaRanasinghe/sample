import ballerina/ai;

final ai:Agent aiAgent = check new (
    systemPrompt = {role: string `kibi`, instructions: string `ihbiy`}, model = check ai:getDefaultModelProvider()
);
