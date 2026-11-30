Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049108;
	b=L9q2Tmc7kGRDeSKrHWzHAwNjwM5ORNpRCU0BRvr1YO0KxpNFe/LYKlO5E1pNQacsnFfk
	 nmPsrcyEYqUq0bUfnJjqreRQ+hyKjiYOhKE8RNd8gvo8TgajOD0E2YPoBgMXwyKyho7tq
	 hZLOwxJ488afb6tJLZ2UF37UP+t6x9vTj8R1w/yFWZMW1CMBlP5UBnCZqTfuARyhtC8c1
	 TDu/fZzmTfwzDSXloCC5MaOQ29qi9mFiPJNUU2Mx6yaYnsunZXMUygzTxdnoUaiOR5xBf
	 zEKWmyOcclhjx4EEipIzWmsHBkBiE1MUY+mV+4xgPU9v8XmdCFqfvYuQDX6rJt8q1Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049108;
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
	bh=vyksuyvDQROt++eiZKtPm+ynNDrKzQgeHNKBcq5Yj+Y=;
	b=vK/WkLe2ztF99O4U70pM+wXhu6FRtcy22TGSdJK7EJJWMJewvCVjVnqpAzzK3Cb4VVQh
	 4/c5lu/Hqa/m33AhpXyaB8fNSsWas3tqilGVkTHyXOPWuigYyU+OYQLqoYWCZDjiUYgee
	 r6kNLB1DsqDrZQJh4CD/TrDAVqxRRC5L5SFxDczKqDAW5ftjNhxNugJhSsqcRW5Nf2bMK
	 Uos+HlP18xKwh+jcyrByPIrMdG4zEtvqXZLrU3d0ZAIJG3EefTs1V230I5/scspdhW70R
	 m9EwtRVvBEgkZ/I8GFQGRP5n+4vAB6XSyUtMliAyDchmE1X4VcWXZ5FlXsvBA4hUoew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=l5hdIVAv;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="N/Zt2MWD";
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19509606A32A;
	Mon, 30 Nov 2026 14:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19509606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=l5hdIVAv;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=N/Zt2MWD
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796049108; x=1827585108;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=7+XJn5kuFrV8xhRacSA1RszRKT6eC0VZZ4iGcGtsNJ4=;
  b=l5hdIVAvK7Ak8gHeOSXGSTtIRzy0kDsGjW7CyOzm4NQkCcC/id6Mysn/
   j8mEndXU/OGGVPgC2VIm61GwqQrMgst3zPD7/f4Vu58ecCvwI3fVVmv0l
   uE6Gooyqukb431h0f1EuJUIGkqpx/9TrtTYqpOlMzVmiA6Mkp59mcbXBd
   R+oXPNzyV1VsU/JRXoV7Z1t9yI7W0exo6XWKQdLFgDgMT0DLwmADlv2CX
   rXvvWyIGuV7ozCUu9hwpWDZ9nANtC0y2LEaOAsOGyRpTfJ32gp6Yi0ZEp
   MOUv+CwWlp6oboal0OLGrexbPku4bi5VLwnrSWTNuXAiA72eZaV4mMz6D
   Q==;
X-CSE-ConnectionGUID: bcJ1MjK7SZGd12lkTBA4EQ==
X-CSE-MsgGUID: Bor1zXEfQzKtAD68SMwIeQ==
X-IronPort-AV: E=Sophos;i="6.27,242,1786982400"; 
   d="scan'208";a="162035259"
Received: from mail-westus3azon11012024.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.24])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 22:31:47 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C0VeXTw0Izei7rCdkwcFjpSZy/Rn/n0tPeVjk7VcdfTdmTDmUSMRjLEg0wbTu5hCoN+zTvd+2VP43fk8bzA+AZwhvmg9rpnsL+69wgODs+wNtuzn+rd27YuZptVBM+SgDIevWvDbZ0p4aAi5Z5vwFcR4GwXETTaoEfyivOylyfPMJNtDLNlvHjAWiDDIGy4B9P6qLH4Wfw8L26myTsOL3u+uBjKevBoqUdslIaUYhgiO32Ksr7ijYQJWd7T22bwNOq3lqpS6gnDkw26VWjWP5R63sV2jHtGESzidcuWmFSVPOMcM/ikfk+p8+HT9VQgAk98ND8rpVqmypLocTZg6dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vyksuyvDQROt++eiZKtPm+ynNDrKzQgeHNKBcq5Yj+Y=;
 b=tnvRLlP8mH1YiJXGhWLBPyziSkhdQSs+SbL2Z0R+qWQSi4klnVtUrwm0DqPSgK6embtUn8BLzle0C7EyNXRP2gue+JipXgjZvbf3IKul4gp5kbP6iNV23xH/Bv0yx4Mwivvxttu4XltB4bnIMZm/PFne0jnGX90TsY/z4opPmreO3eF2XHFxZQvIY7pKpwdYUTJMD86T2UdCkkJWzeTBBVdsYB4fN/c/VrpSS/Pk6zOoc/BUUjhaLx+rwFajm4IkkVDQY+8xGO/yha1zgWZgPJhyzb+s0rCYw5GwzgJRw6fSc0rvgXP3y6Y3q+lAPdgZPrhwWH+ZZBfUKjuVZxh9xw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vyksuyvDQROt++eiZKtPm+ynNDrKzQgeHNKBcq5Yj+Y=;
 b=N/Zt2MWDv4XqsFWub7Wb7qXNgE6BS7hJX8HZ2rmhAM74CcKgkf86sUuwD0GOj9P9IuuzhmLI66vDa8tZjozEznK0IMsVVYdpwtrolzPavrNBc0lFbw00Mraj3ConUEXcCOtScbGYMB78sv7oWmZ4MzpOiUnwPIcIeUHdzNxWgtc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ2PR04MB8893.namprd04.prod.outlook.com (2603:10b6:a03:542::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:31:43 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 14:31:42 +0000
Message-ID: <3921c558-19eb-4357-93ca-6036d1e003da@wdc.com>
Date: Mon, 30 Nov 2026 15:31:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] btrfs: zoned: finish raid stripe tree zones once
 all data is written
To: Miroslav Cimerman <mc@raidlab.org>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>,
 linux-kernel@vger.kernel.org
References: <20261129235226.459661-1-mc@raidlab.org>
 <20261129235226.459661-4-mc@raidlab.org>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261129235226.459661-4-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR3P281CA0085.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::22) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SJ2PR04MB8893:EE_
X-MS-Office365-Filtering-Correlation-Id: 54dece1a-87af-4a7f-787e-08df4eeea748
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|10070799003|23010399003|19092799006|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|11063799006|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
 NQS8itNnFZUS5WrX+cVma6en+pi9Gcynbtem0m0D/kxkPUv1sPzdqarPwTXzWSY9u/ar+dFmzG8FupziKEkX16LU/0+vrb6VyvJfiMHamuuFCAe/dz3nZ/Q14AbJaW+LQmhoqm2AEgd92CIPpX8DMF/zTHIQ5mjQgOLS5fNZ/3oJFcElaKCaDE+WcwAATu5NFwP01YREKPpqJlv8R7dwq+0MgxzawTarkhD8wlCF5Pn3D/tuwUeKKkcgo55OPDb95bnM93/JHKwxo+fNWG4qn7rfwA4LMXb17LSmIhyWXL5wiLhsIaU6k1Z3517V2v5NMFkp4ouPIlbUIicA/mdD1X8kwxs/OUV9i27ttSF2alww3WLVk4Eb0EmY5u0L6/wh1pvuXuGhIQh7zjnOFHOYQfOfB/Dfthk8d1/UBGPLGLSH19MExS/WMYFDjKzXth7u/85vIT8fzEygCko1E++IKxP21DMMx0g3m7wri30JqGgK12lSSRzsFPtnNmFTfitTkAgg+UXOPAfbWRXNXrtJxhLtO4/HIV0kASvL88KEtdoVXBOPn5KDf0/HdHUAYN++Y4FLL6fD6roJ6/624GVSRdLTSTNxKhmKI33ztuYyZdWnNbQyBypcMLmL+u3lcrUkzOll5H+/nWD/IxMAyWUVnHcukS1p9gHB8ii++ASlxJc=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(10070799003)(23010399003)(19092799006)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?R25SUzVGdE8rZ2NBZ3BrbGpUK1ZjZzkzQnNZK2hjUFcyR3hwU1lTZ0ZLSGdX?=
 =?utf-8?B?S0hEZUk2Q3hLVm9PUGwxSUtBVlo2QW95SGhONkN6YmhTR011ZzNMejBFbytO?=
 =?utf-8?B?V3dPYjRreUM2WXFST0RjekU1emdBOXdFNFVWSGZDUkUrc01tMzZDcjJpVnVh?=
 =?utf-8?B?M3JJTFNqZ3kzbFc4QXNkTExFa3Nsbmg4Y0JGeGtYVjk3clQreU5QdHJkOVR3?=
 =?utf-8?B?U2d2Q2F3a0ZDUmQyeXVFK3dHcU5DL2xVVXRBUERReWZxN2lCR2JOZU45a1g3?=
 =?utf-8?B?aTgyRkR1NG5wT2UraWk1czJhZkVqMDFuRWdIaUVUYkwydzNLdzZ4OWRvUTBo?=
 =?utf-8?B?K3k3WERhemxETFR5SytZSExWeEF3WUh4aEVoNVN1dTRnQi9JMEtQRDNyWC8w?=
 =?utf-8?B?RGNsM0JZYVpuZURmaUNKa2o3SXFCYi8wQVg0dkZERGFwRFJ4TXRTZmFoZHhD?=
 =?utf-8?B?NXZPQU9NdURuNjdmMndEYzJEb0dlbFRPZ3Y5R3U0eWt5RmNqcGIzSERvSlZz?=
 =?utf-8?B?UGpSRXQ2eXlMMUMyaEUxNzVVbzhxWWxvR0ViRHA1MVFiOTMwZ0puMUsrM1hr?=
 =?utf-8?B?djdrUEZjSVRvWGhPc3JzMkExZ2pNakgveGRURCs4K2tOMGR2cFcvUk9tRW85?=
 =?utf-8?B?cXNzL3hCQmMyam02eWxyMHlERndjUm54Snd3bDA2dVl3ZFpvcjNBQW9DeFQr?=
 =?utf-8?B?eDZRcmFjRVhCM2EyT0M1N2swWC9Ua3R5Z2VpMnkzUGI1UDQzUW0vb296VXVv?=
 =?utf-8?B?bjdHUWV0SXRjMi9UVnJlcUdpVHZLcENjR2VpRlJ4MlBJNyswRUIwTzhOakhZ?=
 =?utf-8?B?WGhTNnR3WFZpeEJ6YjZ1QzR2dGVYV3VJaWVxOTk2eUJKMFpPNGMwSWFuZDBN?=
 =?utf-8?B?MWtFYmxqdVZtTXdJQktRWEF4Wlp0STBHVWIrSWJic1B4TUFaN1g0RFB2eFBB?=
 =?utf-8?B?REhGUmVldkVVZ25LTUtpemxqZkVlaHd0ZldYK21JMlNzMW9Tc0cvOWhndkNs?=
 =?utf-8?B?N1dVSmZrS3NmLzlwZ0NNZC80K1BMYVp5UzJQOEJXUzEwQmVTb1NVRHU3MVNa?=
 =?utf-8?B?eGlkUjI0RUdNUG00aGhMSU5WcVZoVjFBK1J3UG9FQldVdFZyVFRDcDdEODFQ?=
 =?utf-8?B?TDFUbDZTWldKVlpnN3Yvb2t6WDB2cEpGQ2NVNFNVZTllelU5TWxvRks1cGZG?=
 =?utf-8?B?anZxQ0E1azhvMWR6ZlBvZzFpejRTV1J3Ykt6OTUvUEdGTTloUW80MytnSTBp?=
 =?utf-8?B?UXVwYjJDd1pNaElyMVdjQmZ3OFhnVHNUK0VzcGhtS1dXV0VUeVhmTjNlcWF6?=
 =?utf-8?B?RURaendRRDFaNGViOUZuRG82WUZSVUw2ejduQmc5RTQweFVvb1VYNmg4Tndz?=
 =?utf-8?B?R2M5VGVJL0Mydjdvd2xLYVZneWY1b2xzRENwMDlOMEoyTDllUkVTUHNFbTFz?=
 =?utf-8?B?RTVZSjY3VWJxVlNmYmpmZWprLzVzWm1EdGM1M0pkNS9rRjdwc3ZrUm9DTEVP?=
 =?utf-8?B?T00ybEV6NGc0ei9UckV0R2hDdjJZKzJyTjZYejJhMXBqR2ltN0FFcGtEQWts?=
 =?utf-8?B?bTZ0WkFzL1laRHJqSENFL2FlZjU5dEx0aUpJb1JQOCt6a1NNeWpOZEhVbFlS?=
 =?utf-8?B?QjlTUHg0RE9jMFQ3SlBYcmQrMllaTG1QK016Q004bFhQOGJRNHhWS2JHNGRR?=
 =?utf-8?B?bEdJTDZyeldtZ0hUd1ZZR2F1akJoVERZSDcrVHUwOHNDMVJIdzcrRnJuS3hy?=
 =?utf-8?B?MzFDTTk4a0V6ZDkzcVpCRkxPQmYrUTgrdjF0ZEltYXp0UlZQdWNaMHFzZmlT?=
 =?utf-8?B?cSswbG5IVmtydURvY09wOXNDdHdxcmE2T09ITUErQ0pTSkYzTVpabC8weSt2?=
 =?utf-8?B?ejRMN1lZREZrbVhIRXhZUzltdFhIcWUvUlRWUUFhcGZWY2dKS3BiUXNYUk42?=
 =?utf-8?B?RkV3S2dpVFp1ZmFTVGRDOWRuVDliRFhibVZNWDAvZ3dRZGJLM1BPWTUvRGRv?=
 =?utf-8?B?NC90N3FvSXBTUGxmOC8yL3ZiRExyN0N2VjQwNHlnU213TkNmMFlGVWJINWZI?=
 =?utf-8?B?aTN5UmZ0Q3FjUXJSZ0pWdUxPQTB4d3RFZHFJQ3VHWVZ1bnlvQjJTZEZFaXNT?=
 =?utf-8?B?ejRNZEdhdmh0ck5vdFRLL2lYazFjNWRQaXpPTWNsWVpESHdHTDcvNXd5YmR5?=
 =?utf-8?B?aWZDQXVaZnYrWGJnOWJXMWJUR3BQdUtBMGFDUFpvOE1aVFlmcGt1U3pmMGdq?=
 =?utf-8?B?NnhsMWdXbGVnZnV4TVpLRXlkQXQyVnlhZGRyRlBET1VxOUx6Wk9jbEltV3M3?=
 =?utf-8?B?MllmN0NqR3RHMWd5ay9FTnVySUdmQkhLYXdadXM3ZWZubGFuZlEyajRKYXJv?=
 =?utf-8?Q?ZdW0SRTmPFKqDdXXyY/FKGepoCd6dD6wi4wIf/eB8ScdO?=
X-MS-Exchange-AntiSpam-MessageData-1: Oyjcnut/W30jGGk/JNV1UD3oxVTj93AXU/k=
X-Exchange-RoutingPolicyChecked:
	hWkDj6+b8VH0DPPCYLBEHIBSd1+O/+VwyG2+iKp+AHCuDqqRX9byZ/rnRixgNTlE/iXo1gr0uRc/Tz9F09ucvu70ghsZPwdfHMPOAZDo9ZCRw/HJg4VL3zCEPqVXPv9cfCNtI6yA0Yp67da6DykYgRmQDGGvSQCdiFkTOW/j8yOiUnUN8sdiyKaoc1FpHpDLj7ylhmY7LyDZ9doXu0oWDI3QGUtDcVBKonx4Yi3OdEVtmnhS8OD59f5MnUrwOZvonMUNr0DENjJT+YBvaymzyOyVWObAoHBawILuORf8WsjzkkACRQzYwyWjwQ6Nj7lfXyB7AIoODLUxQJB8k7Ap5g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	RKoBbXAWwPHQSHGiOztrNfc5aagpD4Om+napS+81GseG5WOwakXT6TiUy/tjB43NLev1S91iTgtvFvh1AEbjOKGJFFSqCd++8p2St4BvOSMWpC0QjjEpRVO2x3TWRmzZCRp0GtwMw9hrHkKrZF+DRwxtpTYS5g+kbyEA0GQ7D6Ewdrtqxtm9Gvlb2DGdtCSCml1xu/9B++sjDL+h7+ZPrndue+dRjEzbltOdlsdb+ndd9U7KB5o9uKkehJZQUPZIZDG4h2W2mkg8El/f/BsmnIponBxJxBPiQx+itLhFk9LS8rzBIx8BNc0oWgDyqobNf2gU63QBAIRxgyNQNL8cJSQ7c95mAzSZ2v5Xq/UYVgOdl/1FcqZPhwwhHSuvsZuBgAloKI4xE+fgJANbiLGZ3qbG2fe2KitNruyKzaO3hv1u96IYw4QEidg+yJhbAavi5YqhRFmhXNJVVogWTVIdh2SGtE00CX0RcHFEZ9ICmfn7WP6fVZE/HHMl5mpG+beZp7N0lKBD4zcSD2CUBuqZIKlYvFqhr4UO8CPYJAIROlAhk3biASUFlGHkaDEkIuntqkKPcCgQcoxQeN0YcwAyIutd3oICbkcJM8g1+DVsTvRW/sDVQMR/cqEwdixYwSJn
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54dece1a-87af-4a7f-787e-08df4eeea748
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:31:42.7843
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lp9H8cu9h3cAbMoWOni3f7/VDL4W90fD17ljgiU6GwTMU0uyRclDuzu2AsJOfVezsQkkef//NhHb8X3O4l4Q+VNal2aJO/UrMJhmM5ghUZg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR04MB8893

On 30.11.26 00:52, Miroslav Cimerman wrote:
> diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
> index 0736132624f8..ce3f7b98f00d 100644
> --- a/fs/btrfs/block-group.c
> +++ b/fs/btrfs/block-group.c
> @@ -419,13 +419,19 @@ void btrfs_wait_block_group_reservations(struct btrfs_block_group *bg)
>   {
>   	struct btrfs_space_info *space_info = bg->space_info;
>   
> -	ASSERT(bg->ro);
> +	/*
> +	 * A zoned block group with less than a sector left takes no new
> +	 * allocations either.
> +	 */
> +	ASSERT(bg->ro || (btrfs_is_zoned(bg->fs_info) &&
> +			  bg->alloc_offset + bg->fs_info->sectorsize >
> +			  bg->zone_capacity));
>   
Please make that multiple ASSERT()s, so we can debug which one fired. 
The new verbose ASSERT() is awesome for it:

	ASSERT(bg->ro);
	ASSERT(btrfs_is_zoned() && bg->alloc_offset + bg->fs_info->sectorsize + 
bg->zone_capacity, "bg->alloc_offset=%u, bg->fs_info->sectorsize=%u, 
bg->zone_capacity", bg->alloc_offset...);

[...]

> @@ -3732,8 +3738,12 @@ void btrfs_free_reserved_bytes(struct btrfs_block_group *cache, u64 num_bytes,
>   	bg_ro = cache->ro;
>   	cache->reserved -= num_bytes;
>   	btrfs_maybe_reset_size_class(cache);
> -	if (is_delalloc)
> +	if (is_delalloc) {
>   		cache->delalloc_bytes -= num_bytes;

Can this ever underflow? This is in the pre-existing code as well, but 
now you explicitly check if it is 0, so if we underflow it, the 
wake_up_var() will not trigger causing a hang.


> +		/* See btrfs_zone_finish_rst_workfn(). */
> +		if (!cache->delalloc_bytes)
> +			wake_up_var_locked(&cache->delalloc_bytes, &cache->lock);
> +	}
