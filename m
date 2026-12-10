Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796900930;
	b=2IacOnmcbUtjA5V1u0VHFz7JHgoblsHQxOTRixubz0bci2JHQeVIJROfs86LKATU06BZ
	 Yqq87E0yn6YrDXlQxmR9S6bpn2KBNBs8zcMmJQDoDKfchHPmhZ19bhNqctOwckYP7dOiJ
	 iCZbJ3WY9q3cpRIZpxsHzMnPYdIKDuooo9nCoop3Ik2msPNKEf/TMaUKVB3k+JWz0s3Sh
	 dESZvsg6g93+G923BFvduR5/H7cvMcbCqp3Z3OiPU7uWuyzB6RXsBwsVeLBThuMmZ2s0M
	 2A1YaTA/WRbwI7caQFN+r5UZ8/da26P/rWj0BAtxnCDr/rzYiir9MB5TcoCGnFsAKIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900930;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
	b=hlSOyHdppkByKRprRtvk5Ymny+p7/sbSby5iPa/01xtGE/fzybhatMBTjRV9Vlt7bR7G
	 PKzs5ISOKGFyziGtnu8bBWYDjKqgXI7rMoA35epmxSBmGN5ZZYG1sQ/M1iNsWuFBm8UaW
	 02fEcTL1TIvNIXilWFJ7Y7f+EAn4ae7a6qJiiwuMHvhW/fHJYQoVucwLnNg5Mvhhd3M30
	 IYPfKYuAqkCpISGHE8kGCH0ESkTls8U9oTHlDwU+L+HjCb1Zc7RExn0Z//X7oU/wXjLjx
	 D18W1U57xUEeica/W7sGPwiLoHnBmznGol9LLNOany91nO0/bqfVU2am8ExZUWfiGWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fUCUB5y2;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=VCnQtlUT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E00606A323
	for <linux-btrfs@vger.kernel.org>; Thu, 10 Dec 2026 11:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E00606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=fUCUB5y2;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=VCnQtlUT
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796900939; x=1828436939;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
  b=fUCUB5y2aIuAzlp3H+LyuSFE6JzGoaB2781feg8HiCWtkD59YW/hfsub
   /6gCxtb5qqHGC9G2PQLq8hTizAB6wyWVt7fFutPUb3HgatPyQKpaCyfmh
   ojgdlCUymgmTWnw3GELcWUGS/uKuGdfq6KI7CcNIH9OZwaH4AYOQ/TDmX
   WBOS3c8mPpRBuelEfpQZGLid0UsYN3j2Dtz8YLXwW+P+d9MH0l+pRwE2I
   cPRlXqszDLOcgj1OU9iNy9eMLZzouDuiN/VrViDavCP7uE6BULE0QIiGF
   2539nebYeXvC38+1JzCeYwjJ5Xm2PHFUKOSBIp7W500WA4ieAW/+4oKTk
   w==;
X-CSE-ConnectionGUID: dh9u20xDTJapHdK5azADkA==
X-CSE-MsgGUID: M9xaQtYQTB+N1EGy767qCQ==
X-IronPort-AV: E=Sophos;i="6.29,89,1794844800"; 
   d="scan'208";a="162964612"
Received: from mail-centralusazon11010047.outbound.protection.outlook.com (HELO DM1PR04CU001.outbound.protection.outlook.com) ([52.101.61.47])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 19:08:53 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uQMJRCxSkUGxWqgydi65m4Z3uMVJITr3pVWo2h4oXBMrF4MVxfhmf20l2Q3Imml2uJIDIrn2Eb+Aq7oSXuMFSL7Lh6/VnZj2v4XzGDF1834QTxIkNIxP28f38I15tLQShxDMGJ9c9277ms59VL8U2sxse7UgLXRf39jhAN4XxdA9E/dNDlzj3JjAdFbo0D46YmZEySQ7PWss2gJx6JYgEvGG0nmYSVAlnABB9be1ulNig0AyORz45yYhOfZiLqSj85t1j1cj6iEC4rz5XCMrWnWO2nt0jSfzUF5TTlV+u46eVNPai9X0uNj2Q2ptYCvIKXBDea92eGuFv8RnQx3QuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
 b=X4lBMnv+bWCcNpQzR1ibcdC1Jxc7Ej23cp0/hWQ7Dt2U33pjbpZDZofNdRm910l46CgIfr3jy8NA4dpmUYhXpO1wqL0UnCwf9znrAUE2Lco6SoBAVBA1PS0fTw/ki9q5vZiXlgM5vjACu5Ih7mmduEHXwy4RbNu0U2K7/XCftDhQ8Ry+FofusPkzq/UtWxZFJhwx+quwexyqagn5D9UbsqCE/QP2M4+H+tz6rMAM/3HTza2abiCUBn8tVuT5/r71OXNN3Q11ILf/VbZ+W10dwHxqDQXZ6wJRb7XVU/2sm3/8xiNIxZaZ/1fq634DPvVPP3UntzWpEZQ+7bXAvpCPYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0hFm4yO+V2KgeQG0ik8lLOHczCQdLX2syeEcd394fgI=;
 b=VCnQtlUTt+XtPiX8fNGyQDCL+wAmLkQIld/OXYKjrX87tDVSYtbpMm18cmyI4eHM1rjW0ber/9SEMc47m9ZzPkJHVUOVoEIyWrLwuqgYBksUYheFkiBc4QSg52xjN8gJxf30bDg2vQfzqFxIHIt9t99D9C7VwsHFJCLnli4BoJQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by CH7PR04MB9527.namprd04.prod.outlook.com (2603:10b6:610:24e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 11:08:41 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:08:41 +0000
Message-ID: <ba106ca2-6c6d-4acf-abd2-73044efe695c@wdc.com>
Date: Thu, 10 Dec 2026 12:08:37 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: remove last_em_start from btrfs_bio_ctrl and
 simplify btrfs_do_readpage()
To: linux-btrfs@vger.kernel.org
References: <48d90a0ed495bb7a0d5eb7978ae16ffa7ee29c86.1796733601.git.fdmanana@suse.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <48d90a0ed495bb7a0d5eb7978ae16ffa7ee29c86.1796733601.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::14) To SA6PR04MB9447.namprd04.prod.outlook.com
 (2603:10b6:806:436::21)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|CH7PR04MB9527:EE_
X-MS-Office365-Filtering-Correlation-Id: 418859dd-d830-4cf5-cf9d-08df56adf2dd
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|10070799003|19092799006|22082099003|10067099003|18002099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	1qXRpYD3qeKNXaD4ewc2CxTxaggkMaFlzpvuTm8Cpz2FnLY6+mTrKWAihoel2DGqgPmYprFXY0y9k6sO8dEIaxRpKtGulSjULGTaJHr535gNlIKOPisE9grRMraCqHy/ylSIP/W3rAMNR6aNJEgC1ZtIkai2iUyXOE6/YrVWRzytbkSiDDpvLItjepVISAAGUP+KqCDLRRA2k+dCikz4pOuYvLwPknWgwc3J48YHgyTjwa6HvnORcbxYwOadO/Gyaa45G5V5Rs84wcQsuaQ7weF7p7CghNqvrGlihRsYl5P8GLlUHzFPRbXkLUiwqp2vu2rMZf3mqtDqCJ/TiB+ECTo9z21ycu0l8edBshtVQUHMaCRxHOVl8tiy/nN8ZDw0sG5gaxuDKqckXDdFqEUfNjx8PScCdcPNcAQxyaWjxpfhrLPPYX+BPRdLn93HlWiNy7KlNeH2sVUliCAH5LGlBQLM7z6oDBlq3A71YnGhGp8QCWNX/2pxrBRbkd5RpKz1MdVGgxMx/jTpW/jTnuk9u8BsVe0AOwaKIMOhVwOiPykxTaEHVW/AIWcDRq7YucNlK/oaWOCovfjFOcMSbgJ2wwyJ4hgAyV1GwwBFiQL9ZOWOuVf1iNcHA9m3HUXhUVFzke3HDiBB3gdM3fLxQyN8BW7dJTAveMTi1phiPM8xOa8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(10070799003)(19092799006)(22082099003)(10067099003)(18002099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2NuZjhxZG1qR0x1bDJ5enBXdG5Bdkh6dHFsUURVWUxXcEVrMXhWdVo4b0pZ?=
 =?utf-8?B?RzJ4dGVodHRET0dCV1A4NnhHZkNlcEtIZXNpenlNRkVmU0JpUFUzbzMzT3ZE?=
 =?utf-8?B?eVd4ajhkSXlXTE1nS0k4Uit2dm1GTTFJdU50dzBZNHdyY0Q1U0ptMWVxMmhV?=
 =?utf-8?B?azlOK1UyMERCWUE2UUZUSlA5dU9KM2paZjk5L0tKcVJxMlloelNPSEQwWFJN?=
 =?utf-8?B?Q1dlditKcnU2cWpGUVczWU5tSzQ0V2dZZVpBd1IvZmwrSzdtUlBJOXBac0d2?=
 =?utf-8?B?SVlFVTBiWjJQQnova3U1WHFSbTZnMS9TWmhmeU9TdHJFdDdZRytYRDBseWZO?=
 =?utf-8?B?M2hSSEVHNGFWUlV4ekJmQ21TMmNZekZIOWFVeWp3Q1E5MjFkVHdXWlkrTWxJ?=
 =?utf-8?B?eUd4aHljRVc0R29MZEtpKzJaSU9qbFZENmZ0MXUzWjVQcXhDejZxbmlPUlp4?=
 =?utf-8?B?SVg3YVFHRkRUVFZXTEtYb1B5WEo2VzIzc041MDVyM21sUm1GTGpTM1ZpcXRN?=
 =?utf-8?B?T2hiYUdKSkRXQ3d5eHpDRGlEaWdYWk1Ib2ZkeGt5Y080WWQxNVdmYWZaZzYw?=
 =?utf-8?B?bXRpSTRNeS9ocW4vUlJ4KzVRQzlvYUpXRVdyQytiL2FSMHVYVi9pOUt4V0VQ?=
 =?utf-8?B?SExZTDZ1WG5ldHRNeVgvcytJbDc5cklFNUVqVEV3K2RQN1NaQXNyYkxhc1Zk?=
 =?utf-8?B?WkYrNmdSd1lFdkZmY0tZWEgzZ3RtQXNLV3FUNUNGNEJpTUNwdUZWZXdoT1BR?=
 =?utf-8?B?Tmx1NHRhbkg1bDFvM3NTRmtvOHo3eEF0R05kNGc1dENhNDBVNHBZQ1ZEbVRV?=
 =?utf-8?B?TDN6bjAvckJEb0IwNnQ3cXBJWm05Z2dRSjF0MEVzNm1PK3lSZXJ4YjZqMy9p?=
 =?utf-8?B?UXBqc01WY0hQWGk2MjFScnArVzE2R1B4SkkzeGhmd1lISW9tQnVlY2s5M2hG?=
 =?utf-8?B?TXdvVE5DOUJmb2RSVzlIVDQvZjk2QndWMzhDUkJNMVZhWXJBY3pJZnpUd0ZK?=
 =?utf-8?B?SEFyNkFwSWNTMzNhYksvNWkxQkh5dWtOU1FBMHhZV3pFamxIRVBpS3AzcGE4?=
 =?utf-8?B?K2dEdGc5MEVLZ3VjV3pQKzFMY0Y2blhBaDN1Z1M4QUpKSzBvTTdhVlJ5VmpE?=
 =?utf-8?B?MTRXTWlUR1g2OUxyelZGWXJIbUMramRhbUs1cXhwOVJhUXdCZkZ3cXhWTlM0?=
 =?utf-8?B?L3NQZktFVG5xQlZvRE9IS3ZOSU1QTXdWRnFpWTVaV2dPZXVGeTBHMEtFdFdr?=
 =?utf-8?B?ZGQ1MlVLZjRkcVZCOUVTeEU3K3NBb2ZSNWFtT3J1RU02WWtWSmlIaENrQU1a?=
 =?utf-8?B?NTZVY3FCeGRCUnBqNTc3UVVXWVg2UVZ3dzVWUUxNZWhzZzBMNmt3Wm84anhn?=
 =?utf-8?B?c0VkYnVzU0MyRmJ5dHdpWElVZUVwcUJZSWYrNkVOTHA0Y3RoQkV3T1luZmJE?=
 =?utf-8?B?Y25UQktubFdlaDFYRWUwYTVHV3pCOW4zZUMrZlkwN1IyTDh6K3FNWnBnSlBs?=
 =?utf-8?B?WHB5SC9hcmsrempEZytRdE9ZVGQ3d21jZkVpRitQVmF5NnZLWFFZQlhIL1VI?=
 =?utf-8?B?ZGtXZHRoeW9ZVkFuYmRNL2psWUZIZ0h1dlNWRi9ET3k3bi85QUg1d2EyVWtB?=
 =?utf-8?B?TzB4N1c1bHpoTjVEeVBnRGZCb3pxenVXZVFDUkQ5TFhTVVpBaytKNzdha0Jl?=
 =?utf-8?B?OFU0QWxwMEtxaFE0VW9xcWJjeGlwL013OGU5dEdOOTFhQWtlMm1nU3Y4WWI4?=
 =?utf-8?B?TWJFODFEUGpNR3d5S0hqMmpNT2c3amZLNllBeSs4M21tOGNsaXFlMWEydXlx?=
 =?utf-8?B?cWhOdk12Sitzak51eEF6dE1qNFZMUFJvOGV0a1J4WTNHTmdTSWxBOGY2Z0Ez?=
 =?utf-8?B?bk5sbFdTck16SUdEc0NNQmI2a2FScjFVckErU0RmblNWNE1NRytoZ2VGcXYw?=
 =?utf-8?B?TThYelZNZDA3Sis2MSswWVBQbjMxdGFNdXRuVjdzUCtOOXo3RmdmQ3RxRGxx?=
 =?utf-8?B?QWNNVHVpL2J0ckMzenh5dGttUVdETmliNHBESCthd1YweWNzM0VZUXpXNHBK?=
 =?utf-8?B?MGwySTVHNmt0YllRemR0WnRVeWZ5ZDhkR1pwajMrOXV1NnMrbUJScXRFUUl1?=
 =?utf-8?B?cDF6TlFXYnFEVzZMM0lKTkMyN1ZyVGRWNXFrN3JQNnRsSE9JcWdmTG1GTzFK?=
 =?utf-8?B?ellwaUk0aW5tYWpHZHN3MW5KYUI5amVRQ0YvUy9BNmY5YWNtT3A5WFphelZI?=
 =?utf-8?B?NFkyZk51QWY3bUJoSUJza0ZyQXRNV2s4RmU0WmwxRW5KS3pHbXJmWjVIK2tD?=
 =?utf-8?B?NCt2MFBVN0NQMDVHSURRbEtUazFhRFpOQm9KdEVXVEZWUGhVSS9QSUtQK3Ri?=
 =?utf-8?Q?JDqtKecc2D/52rIw15fOxGFDIozGgSJ4y1TVsLDwum/d0?=
X-MS-Exchange-AntiSpam-MessageData-1: /rniI3GEquFdt0O1MH6ddr599Rb0EajAWis=
X-Exchange-RoutingPolicyChecked:
	A2p7wPOyQ2YUIh6goMfvmZM3jaW+jUPRrxkwzykuO3Dp+C8ZaQLnvovpBnDRshhlWHMSq6JtSUw+kTT7SRUjyN2XxReMov+GxBcUHrEINZk4/SESxwKBpDzRnxcid6+jzj6iX3izPpA+6Xc/4cNeI7nLwzUmuE04kGJHdfBb21Ru5wdtQsSFgJBGss88ePaeojiiPdcgnXMXYDhe2VuxGf5LP1+cA4EZ9wDhMxu4wjZK2hVXfhUg96R7ywpe64FqeA5aeTzA+Ic7cskjFdGxcv0e6s+HCDwj4TVKzx1vQigJtwzH7X7oBXc9Jdd3RveUh4vDakhMP6Ya1FkUMh6VXg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	K7noVPH4uL2xj4w24Mr9F/ov0Zs+k7eByUYSvjOzMakW0DWsGTZn1FI9aov+FO56FHwoYYBrTFQbTUQluDuYPE/jP45vnl6m3YIDRsBmZjQ3ltKft6uaL3ZEDVTqn5hi6bY6krLhyTmqD6sYVWdZ4IBpgkdYXQp+9novJdRVY0s3Brju1nt+PMvdkWczVBx533qNNFxdvX/rr0NlQAUlMAgIeFT9pecq8+31GVWbBcHuU7gbyCastXXA0Wtamt3Fn1KDTWI5DNalhZQExp0y1SLDI1hCC9D76f/nu/9Y+nDRsm0Cvo446mAF5NF5ton1jJklZwl0HYuxTuRxpf/dRxrrp47Gkjd0fvALYmQyH5MPlf76Ce0vVNx1OGnKxf8V/db0YsQeOP8Q4lWds6qWQ7nWiGr8HCe+hISh63npcs1zYZm3sbPbxoCKj0MzuH9R67ouumX04omQ+pGp+AKpUKnV3QneYTj8Pufcyord7Ws67BRsnfRg4uigGZKXa39TSoiiJAHxCNZ3pbkNDcvSTyGs8K1aX4lqA9lFL1SD0qVRptW7xMnABVdge2zKf1MPA582QbC/yxwJTyW6MwvDrHGlQDA/Y+eVWk552Klz5KRImqxBi+/AhO7ARXy2qdRO
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 418859dd-d830-4cf5-cf9d-08df56adf2dd
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:08:41.6393
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RM77mQuT+HLhjskYQWYGCoJe+CScE8+OISMB07TjLbFFoods2nsM3lIWc3g6rOxADyFJ1c9O+MUVATH758iHe/GYAxuqsWD8JnwNhE/rYtU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH7PR04MB9527

Looks good,

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

