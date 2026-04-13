module.exports = {
    repository: {
        owner: 'bogmanSDK',
        repo: 'dm_ai_test_project'
    },

    jira: {
        project: 'KAN',
        parentTicket: 'KAN-1'
    },

    git: {
        baseBranch: 'main',
        authorName: 'AI Teammate Igor',
        authorEmail: 'igoraiagent1@gmail.com',
        branchPrefix: {
            development: 'ai',
            feature: 'feature',
            test: 'test'
        }
    },

    smRules: null,

    additionalInstructions: {},
    instructionOverrides: {}
};
