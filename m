Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600248;
	b=fnZVlyUCy82SBdBXCez+KFKcI7QikRaKJtez16ooSJlgB0j9oBOeGu02xwSLPIJOHPG0
	 5mxEXY2szA3UnAh+EpLgmur2aARoIn7FDEAVthjUtxeGZLpaT/XL47z62235d3iK1SJB4
	 +4PA2328aNNfdj/aVmReCdq3pCVkZAM61xoGiGzk1eaiNA8toZsXohTbp7z14BKgsNDes
	 7u7Y80dl+kr5owqp3SCvYbr6AceYyTLwuHGWepU8jhd8SumjWFuYAkAFK7hMmPWtK+KQy
	 JxREy2XKwWYXXBD4ipRIPDfCMQCSEy+DkqcZTEEaKPTbZrabwTvfNEjuuLlDNv3wjkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600248;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:WDCIPOUTBOUND:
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
	bh=nDUlf+pOuXGYHvC1P8dcChilXWX0qvfQfstSfUnvprU=;
	b=CbujQnymHIsBb6qPMXI0VuLG3f0TPBVXfoWUKcpxJuhhVicnVN80ZvVLZh757k2fCeR5
	 cTk5jsAmxN66s0G26EZeI9IsMHKqjF3QgRPqR83tP1QX/YxoKIOuRYJBlK5XHb5yRsTiB
	 2WrnvFgEivtlT83yZE1LzL6TR/AlbOOfu35HlOpgkAXBwQGhb5rx2ns8uF8/spvpAsjvN
	 R8Yy86CZOs35uqGs5HeUrbBuj4URDdvhXvon7ocjqf4jOJiQ3Zwcwmm8UZL9xTvECEgjy
	 HHjHMm1GFxt3l+1vCg5VcmQvcf9VcDZEvV461PJhlVsGHvKG6A63PBGcblib/Q+Iq6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kFfXscs7;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=aLT5BkYS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A97606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 13:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A97606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=kFfXscs7;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=aLT5BkYS
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797600247; x=1829136247;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jUXFq3XijeMA3OgZ0yagO62PoL5A5QFhlPvvHcGje1Y=;
  b=kFfXscs7tQCU5CTnJJYTA/9uNQRcfizstwHt9+ynGDQLdU4Z7CNG1QYG
   RL/HkHbIZ1mUtQECS0T/5bQG3P+L+TSEt5Q4qpRFfvEwrYoDYWlOOODz1
   pWKmtyGaB+cVtotILDa2ik+atPW3ZJUvlhWMbevOdSWhQJS+IPsaeje7e
   CVMIykCuY/L8ff1fhQWry37nFWejDrOPE/x3eM3/aoX66qXf6F87ucCiR
   VvtxV/W/ohIef75itfbOGzxJIAefQabLyKrn+LZX2lOGwuZPS2bOnSrZZ
   3Mbpuhke2ZkWuUX0RLItDnHEXTHaFOWIngfyOOmAKFtX1N7o8cUnEIqbB
   A==;
X-CSE-ConnectionGUID: JxoH43KHRj+4x60Zaw/P6A==
X-CSE-MsgGUID: bEj5yFcGTMCKJy8ONs/Leg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162700166"
Received: from mail-westcentralusazon11013009.outbound.protection.outlook.com (HELO CY3PR05CU001.outbound.protection.outlook.com) ([40.93.201.9])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 21:24:00 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b6uL8Y9sR0iZV7ofqohnzEeB9FqZ7zG6DAtL4prVhDVgc0H2vMEsJebnidGeB7/cCjvbHEpAqri+VDLVKsDKLgG6LetBIeg8zTpYm2DFikTMk6akhwl9SGIkBbF5AM1aUcBaiSSjAGz2aT1qeeuMVcy9Z+/jnAf7e5c29KSkVBChT870R/WmQc/yhn0GeqJeuoHE4hpo82RPmVSMIGdVsc6YZ3O8YSTH1rzSy8pgBoyuybxUgdU1aUDimUmgLZu472NYHs+gpKq2qQ/AmsE3uC6fZjrZf6Hm0pTV6urwdCKgIMnw4Ne+howjHUNnvho9Evz9HzrQB6F9fso9KGhorg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nDUlf+pOuXGYHvC1P8dcChilXWX0qvfQfstSfUnvprU=;
 b=DHcdF4x9gnZkt6+tjpkW3mVnkMxjq/feYmKxel0rwrXoepJhXoaCxHcimTgQadWtlsnqdtld1k9m2yh6BT7KeianMnxlINa3FYYzDBzY9mZpD5JDmeIxM6YtxZehFUU59HCOE6shNX2nPMZLP8Hq1atRoHv3bAqeSbncSif1GmWsj7m3nzP4+2tijEWNbu2dH9xl5rcVaZVntFRove1+Bj6wMAZq0FE4JYLODM8ND387Vi98tjWIG0uiiYXm0vXg7JIcojUCK83PTzgy3iMAjAA+qTgGwz7hqy725z0i/7Jm6OV6TO5RQf4FWY6R8o0dk+RpvNyBqqVClFyGprzMeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nDUlf+pOuXGYHvC1P8dcChilXWX0qvfQfstSfUnvprU=;
 b=aLT5BkYSH9H3jyVrlZ9Eu9OuYiUn7kaSC70ylVP1TgJWlFOWpl28PeBUf+GrcLLBBuUjmGsgb1hqsmntCAgHUqoD0m5jBD1DOBhCL5DrKXXe7kqNN5Nz5MsGGQHACuBiv8eHPwKqckhMVKSJyT27zGGd4MpNa2wkijqPL30Mzvo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ0PR04MB7469.namprd04.prod.outlook.com (2603:10b6:a03:296::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 13:23:56 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 13:23:56 +0000
Message-ID: <21afe361-739d-4813-832c-a77687f40143@wdc.com>
Date: Fri, 18 Dec 2026 14:23:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: Filipe Manana <fdmanana@kernel.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>,
 Naohiro Aota <naohiro.aota@wdc.com>, Josef Bacik <josef@toxicpanda.com>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Filipe Manana <fdmanana@suse.com>, Qu Wenruo <wqu@suse.com>,
 Boris Burkov <boris@bur.io>
References: <20261218112953.613372-1-johannes.thumshirn@wdc.com>
 <CAL3q7H5sto4GiYV67nSskQa61GJPsD7vHXNiQJoqsXffGfcHKQ@mail.gmail.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <CAL3q7H5sto4GiYV67nSskQa61GJPsD7vHXNiQJoqsXffGfcHKQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P189CA0034.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dd::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SJ0PR04MB7469:EE_
X-MS-Office365-Filtering-Correlation-Id: 003ff5dd-9dfb-45eb-cee0-08df5d0a2aed
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|10070799003|22082099003|18002099003|261009223027099003|56012099006|11063799006|4143699003|10067099003|261028144727099003|261021135927099003|261021123027099003|261026121527099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
 p+WfKDU8RsAkj3I8FKkVx+mpdsM9eYgrX0C2tR4g2Z1dNJNS0GBz3g/gn5AsjDdyazVceVXPD0U9HTppL90RAU6uZXpLBQdtLvu4QQAAYLcg2u3djr0Mty6mArl0qEsHnivUtxhTxBuTWO0TNWfKT39zxeNyNT6PpWOlhO+4iDawM0NzI52p5hYYrQF9b9f7zJZi+Ow5GBUUKCvItz8w73ZsQH/derPSyEIu/Ktb939jO6jxtVsMo3eF/ZVgugm4tcZtIhK+OScXPFU0L0D8zcvV451TBGra8kSyC9JDxnMbiurQbOipO9sBW54VzPgvfQ8dx2hcGAPsATTbt6wTmFaQ8JdGccyDuxl1DG5hEZX6GD8k5PFPd+ySIW714PzqSZ3PEdcdwrY8g8f3oZ13tmV3W/v9uccqnmirUsr+4bD9JYC8xlqVaM429UcP2TaxuWViIuIafsgGValfDwpkxYxO4JDAu2wY+bI5fc3euuF/2lCzyqneiwdskcNEN+yU86kw17GmltKsr0GGBEli0+wqSa4dxuaUCB6l7biGBlfKni8YWzwd8WuJHPcWT+/Qi6FkjXwFEbHCWUHxoeNh8n7JNvqxZrbv9xGfeK9+dAtGJc3zLB6M576ksUSo0IHyWCDBbutM0pDblVj0wJww8s8U5lzy2yco0snKBCuqjRA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(10070799003)(22082099003)(18002099003)(261009223027099003)(56012099006)(11063799006)(4143699003)(10067099003)(261028144727099003)(261021135927099003)(261021123027099003)(261026121527099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YVQ2NjZlbTYvdTd2ZGZRNFlxbWhvTkZUQ0ZEU3ZkTG9RVC9OZHhDYmhjdXox?=
 =?utf-8?B?VVQyTHVnZXZvcUtRRENiNnhQc1k0dCtsc0wzS3JFdkY0UWQwM2xINnZBK0pK?=
 =?utf-8?B?UjZ2U2lOL3F5S3M4bXNwWmlRQnJXemdDUGxKL2xlcWQveEc2NnVxTk1iYnZh?=
 =?utf-8?B?NldURXlXNnBIUmh3aWQ3UUJBOWtqOHpUL04wUUVKTlNLUjJLVE5TOGVNZWlH?=
 =?utf-8?B?VnhjVk1BbFZ3c2QrdWxZRFpvVUpwUkw2RzYzS21KclRhbGtrVjlhaXdSekFj?=
 =?utf-8?B?YU1zeTRteXdLUGU5RUlUdXBzUm5XSUt1RnFzNWV4aFRkZ1hYaHR2OXprNmVO?=
 =?utf-8?B?OUx3SXBDTitSbmdhOVZFc3lkZWpnc0VjU1BNV3BuWjNCQkNiTXFrUG13SlFk?=
 =?utf-8?B?WjdQYXB0WCs5dFNkeGp2Skg0aXh6N2duUTVVR1pxMkZBUVJrM1Rlb0hYTEVn?=
 =?utf-8?B?WUxKQVVLc2hyZWRpR2VTaDB5RVJiZWNiaExLaWVNOUZ3b1JWUjAwTnJuZkRt?=
 =?utf-8?B?Z2c4Yi9RWVg3NkJtZzhuZmM5WVRKUk1YMjJ4V3JDNjI4MWlnRFN6R2xTY2dy?=
 =?utf-8?B?L2g0aUs1SlRNdk1BVHR5U1AyMmJaRnkySGZqVTNkaWs2VHYvd0xGTzFFWmYw?=
 =?utf-8?B?cUYrV3lOcHNwaUxYZkt2N3IzTitpQkxPeEJTV0hpZHdhZlZzMGhuNVVpT293?=
 =?utf-8?B?VG9yYUs2aEVtS0JSMGJMUGxoeStIZzB1amswVXp4dEtXYmQxWFdxamdsaWI1?=
 =?utf-8?B?ekVmUk5VSVVRU0tMMjM1eEZ6QVFFN2M3Mk1qMFRLK2duMjJHVzFYYlRNY2hp?=
 =?utf-8?B?eEFZWnNQSjlhdEhkSmwvVll5SGdsYzVuaGRWWU44WVZwWFpDUkZjNkVNckV3?=
 =?utf-8?B?N0ZrY3VmQU1HRVNzcThmM2tIYjlIYzZHV0tCQnB5V1Q2R01UUEdrQ2o0ejdL?=
 =?utf-8?B?VWV6cVNlOVcrL0hVbG5BeUMwSGpscFZSWWVaMUlBTGZDVm10L2V2TDhXc0F3?=
 =?utf-8?B?NWxpTGJFZWU3emtxTElpU0wxMStGM3RpbEVXdWZqYTJRNy9XUXF6QzNvaUFG?=
 =?utf-8?B?K1JqZ0hrQzJGdVZ3OUZiVGNRUzRBRjNDbkE2YStOSFVJTDBINjZ5VitDR1RV?=
 =?utf-8?B?WHladGVka204VkxmSklMcGo5NldWQmdmOVg0eTMvWmo5b2VXcmlDRFJUMy9Q?=
 =?utf-8?B?bkxXS1BkZFlHdUQwMXFGWjRHNDFnVGVlZjExSkppSWdCd0xwNmpYaFAwN3hm?=
 =?utf-8?B?WTJlVUxTVHNFMW93TTlIVVo0ZmRDZHo4NGVEckVORlVDMTJEaXVBemw0Rkow?=
 =?utf-8?B?aTNhbDRkc2NYK3N6MUxtUHR5RWs5Q1NKOEFnMVFLQkpkY1VEVmc1KzB5ZVRK?=
 =?utf-8?B?d1RKRmNGWVRranFaengydkMveldzSVhObnJZMWJHUUxOeFFDREtTNGFoL1JC?=
 =?utf-8?B?cnJPeVVSSTVlTlNibUpRcGZrcXoxY3kwVEFpL3puKzd4TUQwaWNGL1IwNXFT?=
 =?utf-8?B?ODU1SDVxd2VBV0ZtTEMvckNhcTVxY3Z2NmNra2JudE43NElxY0RhZGhnUGlM?=
 =?utf-8?B?bGRnWThlMXpUdTNIdWMwc2l6c0pOekRYellDSXZvRmNZUFlMbVpPVXJRREhC?=
 =?utf-8?B?OFg3TUNKVTRVTzYzOGI4ZHNXcGd6V2FkRXdvaDlRKzcwUFF0ek5QZm16Z2Zu?=
 =?utf-8?B?RjluYjl1Qm5XdWVGRlkzYXhFWE9WcktRdHkwdWw1bjZ5WjMwRE9hbSs5NlJZ?=
 =?utf-8?B?c2ZoS1ZxeWlRTnJiWDlydm14WG1CWXJyS0FEemxRVG1UMGJURkMzN0V3R0E3?=
 =?utf-8?B?WVRzTUlySExiK05wN3c5YVFmRHdaMUlkbEd3QXAzcVA2VEtiQVNzMEROMnZ5?=
 =?utf-8?B?d2QyQll3MkROdHVEQm5OU1dFb21YbE1iblNQaCtIdmNaRnVPZE9wbFVyem0z?=
 =?utf-8?B?SVVFNjhIa0dJSEo5OHk2TWN3TzIxd0dWSjk0czk0TUV6UG1RODJwbmN1VnBG?=
 =?utf-8?B?Y0hTSDJYemlIM2NuT2NNUm1FT05UWEdkNzZEZENVRGZVbWw5bnRoOTg1THBp?=
 =?utf-8?B?c0MxVXQ4UkNVNDhsdlhXVUd5RGJWbVd3a291M0paUnNESVR1OFdtb2dwOWtY?=
 =?utf-8?B?YWFKSkE0RDU4YWdQcTJCRTFIa3VJd21OUExnNUdkU0ZXdlBQcklycldOM3VS?=
 =?utf-8?B?ZTNmZ2d5d3RuYm5PNXlqRTBxZTQ4cHBDdkRnTVd1aTdva0dlQmhaeDI3SUhK?=
 =?utf-8?B?c3hLQ3o1V2l3L2kvMVczM2IyaC9OcVpSLzlrLzZKWkh0djh5cHUvRThxVTc4?=
 =?utf-8?B?NHVBNWpTajRQTlhJUlpoTlljYXU4NTlZd0c0a2thSUlsRlVvbHVQNnZCUTBz?=
 =?utf-8?Q?hZlVvmCKbmZtp78sJ3uDKTl4f5zbTzAuWy8lNKCDNbggp?=
X-MS-Exchange-AntiSpam-MessageData-1: K8CgMI6lWlztPP8hd7DICXrgNhNaeHTrZsk=
X-Exchange-RoutingPolicyChecked:
	YbVKg/grWmPkqlPvQQRAL+ycNcX4pSpZcK+kgTpH78sBZPm9PHt48H+FlnBwSj4ly8193yHt+DcbQNm3YLlEF11jnVbBldsHi+pS7rBmXeyYQtUil8pHzOgixLao4/6RUGCEupHmOPGYzP5ZfZK+UPBhGcJlflwrI3YncyGP9YJzEa8zmrNhYgtLDNJWmbiGv0Q6+XPu8gBIOrc8QOYy1RRpTI2KbFOT/a3ZGjz1WLH127xfS9haLD0Xca6woEJAV7NpaZd1P0Zq0T8AO+UH0XabtfxmmHFLK/G3EGoO4HT14jqgF3aeV3hPt+WGNdtjsIOdThW4+oHibsXM91weGw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	MjFTjHZGptf83hrxtI/4f6MtwEnatadohVbcAtdhxJT7sVRMcr2c9yzR0ddwVEv9mgjl+Tpk1ZQh5wdz2pUVgatzPYvusZ7RCcjQE3zye1eOzHM1loy74znYHYzmLw1UoDTEKU4bxuWSDOEr5BgPf5sTWIznW/7vfQDJHd57iED067zCUQWy5c9W2Cw+r4tCNl+Fm0Ic81eBc0xHxh6G4EgfjoHgKV7FY4EN+AfWcUEavuEuehvDyp2jfApTKLozr9FLJbu/PnQeSeWMhqzvYXPnAg8Acj9okJQRm6oWlLt0BP0CsEz3a/fO9kfdWcXi5tCOzCPudhCUYUObCKqjyuRESnSh+51YDn45PqEjxNDpSYrlCM4+eZy6YIiHpcjWNz3DHiUm2PVAjVY0rxjzWGqDJ4Na1cmdoVfacm8Hr+0Xyxd17e+ueG+DnL9se//pOzwt1IbRNBe7WhK9AMpwxapvGhpfU53IWBSJGuVnxtjT00/TyYyjjk2W4bdawKTZXV5L5R420QE1PQXJpvkWb0QyCKACftxcwdicWwoiZysVOfKXnptcPg3wD1C7TyCOweTiSlUiUcrr/DGe4iC+U2LHBjVmsnFTrnvIMY+MRkyIVfEYCM3mjHSwm8LrPDAF
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 003ff5dd-9dfb-45eb-cee0-08df5d0a2aed
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:23:56.3352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OwE0KdFkJfukHIAxl8iU/UugVFRxVh1XA784hIZ9M+EhEe85CF92/JMBHp/DfjBC/b9m7y9HkTR98s3gDEQBwg79eszDMKfgCksMMuhE/rM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB7469

On 12/18/26 12:53 PM, Filipe Manana wrote:
> On Fri, Dec 18, 2026 at 11:30 AM Johannes Thumshirn
> <johannes.thumshirn@wdc.com> wrote:
>> btrfs_wait_on_delayed_iputs() waits until nr_delayed_iputs drops to zero.
>> That includes delayed iputs queued after the caller ran
>> btrfs_run_delayed_iputs(), which are normally run by the cleaner.
>>
>> When the async metadata reclaim worker waits there in the
>> RUN_DELAYED_IPUTS flush state while the cleaner waits for a metadata
>> ticket in btrfs_delete_unused_bgs(), neither can make progress: the ticket
>> can only be satisfied by the reclaim worker, and the newly queued iputs
>> can only be run by the cleaner. Unmount then hangs parking the cleaner.
>> Only umount is reported as hung, the reclaim worker and the cleaner sleep
>> in TASK_KILLABLE. Seen with fstests generic/751 on zoned:
>>
>>    kworker/u80:10  btrfs_async_reclaim_metadata_space
>>      btrfs_wait_on_delayed_iputs+0x1b2/0x2c0
>>      flush_space+0x3e8/0x570
>>      do_async_reclaim_metadata_space+0x11b/0x310
>>    btrfs-cleaner
>>      handle_reserve_ticket+0x26b/0x710
>>      reserve_bytes+0x4ae/0xf70
>>      btrfs_reserve_metadata_bytes+0x22/0x370
>>      start_transaction+0x4f8/0x1580
>>      btrfs_delete_unused_bgs+0xa4e/0x2110
>>      cleaner_kthread+0x2f9/0x4a0
>>    umount
>>      kthread_park+0x105/0x180
>>      close_ctree+0x10c/0xaa0
>>
>> Don't wait for delayed iputs in flush_space(). Running the ones queued at
>> that moment is enough. Iputs already being run by other tasks are no
>> longer waited for, their space becomes available later and the reclaim
>> loop goes on with the next flush states. Waiting can also loop forever if
>> new delayed iputs keep coming in.
>>
>> Suggested-by: Filipe Manana <fdmanana@suse.com>
>> Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a waitqueue")
>> Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
>> Reviewed-by: Filipe Manana <fdmanana@suse.com>
>> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> So Sashiko has a valid comment about close_ctree() now having stale
> comments after this.
> It would be great to update those comments too.
Missed that one, sorry. I'll send a v5.
