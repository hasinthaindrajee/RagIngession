import ballerina/ai;
import ballerinax/ai.microsoft.sharepoint;
import ballerinax/ai.openai;
import ballerinax/ai.pinecone;

final sharepoint:TextDataLoader sharepointTextdataloader = check new ({
    auth: {
        clientId: sharepointClientID,
        clientSecret: sharepointClientSecret,
        tokenUrl: sharepointTokenURL,
        scopes: sharePointScopes
    }
}, [
    {
        siteId: "globalsubs.sharepoint.com:/sites/connector-test",
        libraries: [
            {
                name: "Documents",
                paths: [
                    "Colorcon"
                ],
                includeExtensions: ["pdf"]
            }
        ]
    }
]);
final pinecone:VectorStore pineconeVectorstore = check new (string `${pineconeServiceURL}`, string `${pineconeKey}`);
final openai:EmbeddingProvider openaiEmbeddingprovider = check new (string `${openAIKey}`, "text-embedding-ada-002");
final ai:VectorKnowledgeBase aiVectorknowledgebase = new (pineconeVectorstore, openaiEmbeddingprovider, aiGenericrecursivechunker);
final ai:GenericRecursiveChunker aiGenericrecursivechunker = new (1500, 500);
