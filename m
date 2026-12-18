Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797593367;
	b=DWAvNCOQHUC9bqqqj98Ne4H2lKeWSkgt4zKFCwoIyTSvONmpAoSeK+ZPQV0BBgKwxXZB
	 7/CpT2m7jrXMIPT0jso5pF5WrQURvnnqySrsdgQM+/q5PLiGZ3Vl//19SZg7chi21xWN6
	 fr3r5HFCQF1x6OHyUjWRHzqeTHnhvKuuyfvEyKK3pbMBbOokKxXCyKAP04Lr6/6xO+fu5
	 zlnmvPpEh7Lvjx+zsDA/oIWN2ZAFlYVF2NOLhMjTXnE6MNoCj9vCdMPTEdMiC1/sl8TTN
	 1fQnJBlWzWrlzPGhVz0uMRQdL8Ye+ljjBgIPhUZBgg6cq6MS+BlJNciVn6CD9wc6v4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593367;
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
	bh=14JAvNLf3xgJK7aXqoVsiORKhe9idEJlceBly146GxE=;
	b=zfkRZ2pmNHVhnHsanoZd1Nik6LK7PoWb/ExwOcQPF6ihCatE/6Yj2Zg8JME6TRGWUjfm
	 2FXrbP2aX2LbQ9y/fsupP4NvmIe8RHMwuLVcFeBjfKTC2trdQs3oK31xkWAKTpLV7VGhP
	 mSN/wV1Cwgn/+oOMzKQc1+ISdW2qdws+CgKmNJ7/UtoNNaLufqUY8vpdyelBLJ3oW1PBZ
	 VUDw6GF0UsjW+chYWNYIAiPL2mS25pK3wIRXOjGN+WQMe3WY+nivrs42XDZmGKxEwO//I
	 Mx8Ta3367y/p9qtzlq64LEcDuQFgUMoU3Mkc2QZyYP2A/28fxiKE8LpkxrRQvVJJhbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=d7Y3PBPd;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=i+lVSvpe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9303C606A32D
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 11:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9303C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=d7Y3PBPd;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=i+lVSvpe
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1797593366; x=1829129366;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kYQSwYPyfAsQHPxTYgDvD5o7jOgsz0L8u0vTjbIRSDU=;
  b=d7Y3PBPdH/nFBW+mRFpZzloNa87OnJoDnSmHFu2e3yBMgUk2ObIfFGRl
   7K21V5mlicauty88s/sONlA/miRsBhVVuesWfGhJxEKdsU08z1wQjQOKv
   fAxyafEjmlkhHF+6cXHm9KisSrESEOmRIoTBqeSBruGu/PWVlgs9r1CXZ
   P3OSXnxImvzjuAnS/6jBZfsjLk/YkbBfyWA0qQt8kJ524/Q+CsBMLbHmw
   0MR3DdBYAl7edSDSWGIzfKW/cCS8U7GNd/x7xnIJX/rsj4VJYUDkV3Gnf
   OBfFiKpjGVvs+5uojfcwgArzfM4Ufrjj7Gj9lEns2I4nsC+5sJFLJej0t
   A==;
X-CSE-ConnectionGUID: eFyKTTQnTh2JYnM0Yzs37Q==
X-CSE-MsgGUID: 1rXtzwOGSAaUVgnacKGYiw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794844800"; 
   d="scan'208";a="162053793"
Received: from mail-westcentralusazon11010021.outbound.protection.outlook.com (HELO CY7PR03CU001.outbound.protection.outlook.com) ([40.93.198.21])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 18 Dec 2026 19:29:20 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fFrEPS6BysaCuW9Ls6/ISr/bQlt8JiazN4ukWoTsReZd2/7T0lSWs5prPb9pgTvnv2Kh0T7sqCd1y5xq1Tb2h38V5Zb086ql/JqAdoTSYflMRUbuj/+66y/wLEIcj7aqiU7xMyZIvXfB0r5IZ9C2leluNitJyUeGv+wP8r1zLCmwrc94q5H18MZPLPwgfKMgrsYtoiDCiirKhEbmfq9rw5SkKxEMim3xJe74EV3b73hy73fXe9TSEj2IKQDgxER6AcRubxRXS5xCGvy12HtWfZZyYmc/15NaQi7UQ8B6fFWiW7MPU1jNZ7VVw1nkffTMZ0Y17QMn1bq5fsIMmRKpdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=14JAvNLf3xgJK7aXqoVsiORKhe9idEJlceBly146GxE=;
 b=LpgDqUyMj6XconJeYxjsvtIp9HmEyB2teoVTzT3vBMEknKa+FWFIkrs6n97smzuiin4XJKpyebHCXly76sr4pADp7FxUVqANXn765zNuu6gEw0o/lHjxo9nEv1dI2T2DC9WRyBBsCbhhy3vWw4gV6ijt9C4ZDGZ2GwBUH86OqYAYzClEUdN20M3YV+BIPWNTctNm+TUUKnyQ9jnCaa0EELToZrKT9CWLj2LonBdXX6mI1wowmIraCjn17FW+xWghowD7D3oGVYX79DGixq6E0RcVTjs7P5DrLxw2LHCuvO92l+RcxwBdttkECvVZjw7vkykiKc7uBMS//jOzVyxO8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=14JAvNLf3xgJK7aXqoVsiORKhe9idEJlceBly146GxE=;
 b=i+lVSvpeiPvoTYZOewxPkN/ICBfWj9iZlNXS0bxQqjcq+NzvNZfP9DNQtj36eBF4ujQMf/y1/LCX1pZJG1VWIF1AALivnij0UEr/Biq3fmdGoOC6ReVwMHpCLAoii7bJ6eFj/x81NzufbIqyeVwMQ8nny+xx4dXLp+WY4nnob1E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by LV3PR04MB9123.namprd04.prod.outlook.com (2603:10b6:408:276::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:29:16 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 11:29:16 +0000
Message-ID: <8746daef-8ccd-4e0f-937f-71c6526e859a@wdc.com>
Date: Fri, 18 Dec 2026 12:29:11 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: Filipe Manana <fdmanana@kernel.org>
Cc: linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>,
 David Sterba <dsterba@suse.com>, Naohiro Aota <naohiro.aota@wdc.com>,
 Josef Bacik <josef@toxicpanda.com>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, Qu Wenruo <wqu@suse.com>,
 Boris Burkov <boris@bur.io>
References: <20261216191822.1765189-1-johannes.thumshirn@wdc.com>
 <496520a2-be81-4b49-b5ad-0273007250ef@wdc.com>
 <CAL3q7H7QkxyPN+XQpFEYbM6-uZ-Ou8Z3X3ZX-nqBeimXc_CH6w@mail.gmail.com>
Content-Language: en-US
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <CAL3q7H7QkxyPN+XQpFEYbM6-uZ-Ou8Z3X3ZX-nqBeimXc_CH6w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4P191CA0031.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:657::13) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|LV3PR04MB9123:EE_
X-MS-Office365-Filtering-Correlation-Id: f97045f7-2353-430a-21da-08df5cfa2627
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|10070799003|19092799006|23010399003|366016|376014|1800799024|56012099006|4143699003|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 g+SWyJ47vGJk2dgS1rpmkr4ca7wlsUBGduVrIZhYPJmQVHJaSZeevoSjIWXzrAoq4pyC0ZNboGlJUaBZFBOo8/qMtRRo04RzqYNdbWQ3UGNSn/WOl3ns9GnOFC7KNn7EVw9XylAq/QQr2yPINMIDkV9sqvJFyrIxDkZkDmNN/UYV6S6OZA+y8FmU3uD9+jaYCuhaItfEy11bK+4PHv1OJ41H3nSCkqRAFejt+/rDTZdqqDmhXgssFIjmUBiw4xVZ1gJuEWMyEYrIt8RGZQhRGYWYl8EmqZOiYgbDgkGm2mpZw3I4CaS7AX3lmxYM8xEMbqxejE0XDwYbx0fc3JNNDWmPPqDe4o6igmMON99Nn7JBz9FhjIn1OM3V5KM2gkp9HYqohOrBEU1kXX1pQTjJxpZEkhT77Z/wZXFT8E99/a2V2PtSqJ6te9rHCJw5NdzeQsS5COxM118mfaNBsV1U4R3MjoMJnTZO8FFvpAJDi4vqhV4ze6creIwvBladg3JLDduZ9+CCH/1iIvp3vP8kpTqIdazvHss3j8FRhsMImlRC56ZlxnuB3a0cPsV1iDaAUZmz/otz7pVwZ/zxAZmagPlwFQz61vLFFzEaKHvJRT/SooJF/bJEOMajQrUlH2Zm4ZPJfPDYfbP5sxiLSEn3aUSo689wuDppp4lOzOAYSIg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(19092799006)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?NWZPeTBYNHNMZm5CbnowM0l2dDJFSGVqZ0VVc2cvNStPclU1c3FWMzh2NnQ0?=
 =?utf-8?B?MXVBSWllRXNlTjFlTjJTYlZIRm5qNkZOZTdxVVB0QzFkRU1aaExkOHB3QzY2?=
 =?utf-8?B?WG55S3cvTW1LU0JCMHVNQjdHam9oOUNURWw4YVJWZktUOWJrQWx5VGxOd0J5?=
 =?utf-8?B?QkZ2aE1XWjlqTHQ3SzYreWpzMjNIOEhmeXpVOU1xMXlxZXl4K3Vja1pFcWw1?=
 =?utf-8?B?ZnAvVVpUcUZRVmFIY2xYVTViYzkwQ0QxWTNSb3JwaXlROWR2cjJoTlg0VUc1?=
 =?utf-8?B?M0k5TnlCMmNxRnh0amhOcExqZ2xiUVEzby9DYnB6d0djblIyTEsyUlBScUFG?=
 =?utf-8?B?M20wdTVrZ0ptR0NRa2NZT01yRjRBaXZvVWsrRU0xcVVCMUg2MElYaEYvclJO?=
 =?utf-8?B?dVpaV1ZSNHJtRHZKdFBRUSs0U1hoOHZBTTFlUEtrOGdJSVZ3dWJ0SUUrYlR5?=
 =?utf-8?B?OURuQnhqTHpzVHZXeldvaVFRa3BXMFhSTWhtNHlrYm54K3FYeGNBTFdvQkl5?=
 =?utf-8?B?L3hNRkdmSGE2NnZWaHY1TlVOTXdYTkhEUGJPQVE1SkNTSThWT3ZLRGZPYVZK?=
 =?utf-8?B?Umpub2YxYUpib3dlTFRxNDJGN21OenlMOEl2c21ZczNpL0Q5QmRYeEJzdnhB?=
 =?utf-8?B?b2JoclV3QlhsNzdsSmgyRkx6SzF4NWpoaE9qZnJMY1BaQnVWdmN4TWxqcXBF?=
 =?utf-8?B?cUh1NWM1OFd3TnJ0eUpkNFk0MVBWQzZCRjZFaXJtZ3ZxVjU2ZU5rbVZ1YmVh?=
 =?utf-8?B?V3R4VVM0VDlRc0dockVpMFM2clp2cjhkcHdvUXZrK2dmaFVEc3djNEd6VWI4?=
 =?utf-8?B?c1czREVsb1Awc0IrL2kwbTIvbFFqVVllWnkzMzM0M2pySDA2Mk9tK3NYejdt?=
 =?utf-8?B?MGtFQWoyRDk4Y2ZhTDBxUVhiaERrYUQ4V2Rmd1Y3UTNUN09sdGFpOUtaTEJ3?=
 =?utf-8?B?Q0M2c2RzODRkTnZJdG9YN1hvMjdZUHV0Y3dCbXVzY3RkcDFRY2tVNGtjVHl6?=
 =?utf-8?B?Yzg3Z0xaOUd0TUI1eTh3aGxyM1pSYjBiWVlXSmpBQjU4YnVjeEhKMlVXRmtM?=
 =?utf-8?B?b1hldE5CUHE1dmg4ZEYvZ2NHQVJORG5iRFBOdEpWUXdLYjU5ZGFIZGYvdkJC?=
 =?utf-8?B?VkJSZyt6L29oSlRhZHd5Mm9ObVg2OXRoVzlXS2Y2UUU4eFBhcHdBR0dYRWZB?=
 =?utf-8?B?QTdCNS8vZTllVnU5YVFzZmVPYUs2SDVXWmlBeFhTVXVRYlRsUTNkVUM3MmFO?=
 =?utf-8?B?Qmg4VldYa0FlVnREbEU0eUp4VVhpQVlVR0IrU1R1K3R5clNhWVlEeWNKbmZq?=
 =?utf-8?B?d2tqVUJpSzkyRDFSc2NtRlJLNlpncFU3NHFuRUxFNGl5NzR6eG5SQlF2T2Y4?=
 =?utf-8?B?UHp0bU1waGdPTEV6Z1E0aDMvWU9Xei9KcDFNZ0djWmRzSEV5NVlrQnp2aWZF?=
 =?utf-8?B?U3BjNFcrdmg3cU52eGpyRnVMTzJkK2VDdHJyR0I3bTFzTGJPbFUyTUxORVF5?=
 =?utf-8?B?Z05teTNwQmZJS0Q3WUIxVU1ObnIxRnR3SmdHRXVmdHFUQWZ2WmlJenFQakJO?=
 =?utf-8?B?dEdvZGs0V2NsN2xaZ3k3NmJraHhyR1RGYWM3SzI1MUNMcUJCMHpoYXBwNE1P?=
 =?utf-8?B?OWlYeG15NGVBeFN0UlZNV1VkZ25FdGkwRmJUS2NwenZuQmptOEtSK3c3ejZH?=
 =?utf-8?B?UFJ4Y1pYaU1MV1gvakFtZDBIWm80ZnpuVGNCQnhJRDhaYUN2QWU4cWNXQnoz?=
 =?utf-8?B?NmE3UmI2em9iK0NISWdOWm5zMXVrYnBRemhPbHpXOUJ1ZkpCaXd5L1FUVGRY?=
 =?utf-8?B?dHRtWkU4RnpNNEpGMlR3SDVGN2ZTR2FqeWVGTnE5ZE1xdExoNGZJdGdpV1NC?=
 =?utf-8?B?WExYV25xT1R6c001Uk1MRERXZ08yREZ5R2x1aWl3S1Jpay9BZlBmZ2hVdTV1?=
 =?utf-8?B?YVVQTDU2dTRldDh6ZVVWcWpYY3VNRDNJcUdqcUwzaGlSRDVDV0p0OTZzMDVW?=
 =?utf-8?B?eWFERmdVQWFFMURMMk1iSnpVNFE0cHUzNUhsSXpQNDc4Y0UzYkd4UWdyQkZi?=
 =?utf-8?B?WjlVakwwZVBCZkZhVDNTK3dod0RIRktjbVM4enpQTVFMNVZacjNvMUswOXpN?=
 =?utf-8?B?NGJlZllneU0xeVlUUGEvS01CckRUckFGSUg0SmtQNDZuVTBreTNqQkdrczFS?=
 =?utf-8?B?bVllR2M4YmxWYzJ6RkZBMGh2TlR4LzRjc1lBNWFGb05xSENMUnhONmZxcXAx?=
 =?utf-8?B?bkJQcFZmS0xRNUxsQ3VJSldOT0V6RU9vZGVBUjl5TERXbVArcUM4Q25NN1dD?=
 =?utf-8?B?WlgvN09aU0V4aFFzbzVKdC9JZnJmR2ZjcnhQUmRPWEdPUGhPZVhLUmtEcmNR?=
 =?utf-8?Q?/W3bwRP/2Jw4rj4WI89ak20ocjKT9KAK7pVVtg/YSErDp?=
X-MS-Exchange-AntiSpam-MessageData-1: KT5c/sApQYp59FsiQndYMI2Tm37xhsCfhGw=
X-Exchange-RoutingPolicyChecked:
	mjCGFD9exP0mz/+xfA5dD/eRPQJakK9hwrs2MYMJkrGKrBNzoM+RT+nYpsOA4MlgA5K9qb9gK39RVHBJcodeVEA5/QZkgGhr3DAXfSNZMuCNPhYgtVqIAUvhm120b2iDv5uQRKryby6qnKcgFCLBgJduBq+vTbiJsuEqw8C0LhPjgcVzH5SsagN/4Hp5A0BiyVeDWp51nLaM6Eib0bzzXwGuTqc+CNPvQ/jFhdOPrKQdhLRMHU/FA65fRD8ygtukBw1GS3cvbHw11RLiYFmY1aQLJ2p+2h08aM6hbYTyM5OYBgrKV7TCuleWVBJiqzWbtvX0dI8vokRXGv5+tduRAQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	vPESm0I7rZ9kFRJHS1+WlBohFeHpTNB4rfUy36CcOlVB4RhekX0W+pAx28CGJ54rguzXKYZOMV1ifpPQ8dswwCkDBYLRJu0VQfGHc+qTJc8T0U2Jo2VYgGv8wxv6Xyw5fCIVzpi/h6E9Xn6j1x3XJdA3cQtGMa094YKMzvIdmW7tNWaCHL3fjFInnP1T+cgdCz7I86lEGYgv82VFHRaHsqRCzcPB5IpNjJUcCSM2pDMKv8dRV+PVvUfK7pq0vNy/s5o20RINXuZHKfQ/PUE7FU8qMjch1OYpNt//IA/ug0ey0f9sntniQfxtD3Ct+okMpoFcjEw2jcFdGDGvvAhZkYiOVmPJ435rYoRp5IkdxepTR9K4sQ+VLZ9fKE6qIbZqomPyG8wBgnAaW0lHeK7R8lcfX+NVhrqjFDUB8cvGqQ5BNUT5iUlRWqYpGYXQMMyDmqMgjf8cFbAIdBV2eaHevZO+god9mi6rMo+njYYmCM5GsKCcSYneKfq3gGwuwAfXQlz7rT5t8VNWPBewEoyXCMYaVUSMmKhvZ+cjey5ranvd/AuocCTCiS617GzsPUJwOV1TpKYlEdVlsQ5nOpQTTsTHJ5QVej2yH1B212O3bJHB+NqIlahbPzonxK5yIHih
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f97045f7-2353-430a-21da-08df5cfa2627
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:29:16.4077
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QvlIzsPvVdJ0TF0rzcrQRJUYRhL6cFmiwGEwKlfRXEO17hM7KXKja8eGlS+/CcjJcxEuKhY1C7APTOjOcy+JNWturkeY+p/HGkN1iXyvNFk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR04MB9123

On 12/18/26 12:26 PM, Filipe Manana wrote:
> On Fri, Dec 18, 2026 at 10:03 AM Johannes Thumshirn
> <johannes.thumshirn@wdc.com> wrote:
>> On 12/16/26 8:18 PM, Johannes Thumshirn wrote:
>>> btrfs_wait_on_delayed_iputs() waits until nr_delayed_iputs drops to zero.
>>> That includes delayed iputs queued after the caller ran
>>> btrfs_run_delayed_iputs(), which are normally run by the cleaner.
>>>
>>> When the async metadata reclaim worker waits there in the
>>> RUN_DELAYED_IPUTS flush state while the cleaner waits for a metadata
>>> ticket in btrfs_delete_unused_bgs(), neither can make progress: the ticket
>>> can only be satisfied by the reclaim worker, and the newly queued iputs
>>> can only be run by the cleaner. Unmount then hangs parking the cleaner.
>>> Only umount is reported as hung, the reclaim worker and the cleaner sleep
>>> in TASK_KILLABLE. Seen with fstests generic/751 on zoned:
>>>
>>>     kworker/u80:10  btrfs_async_reclaim_metadata_space
>>>       btrfs_wait_on_delayed_iputs+0x1b2/0x2c0
>>>       flush_space+0x3e8/0x570
>>>       do_async_reclaim_metadata_space+0x11b/0x310
>>>     btrfs-cleaner
>>>       handle_reserve_ticket+0x26b/0x710
>>>       reserve_bytes+0x4ae/0xf70
>>>       btrfs_reserve_metadata_bytes+0x22/0x370
>>>       start_transaction+0x4f8/0x1580
>>>       btrfs_delete_unused_bgs+0xa4e/0x2110
>>>       cleaner_kthread+0x2f9/0x4a0
>>>     umount
>>>       kthread_park+0x105/0x180
>>>       close_ctree+0x10c/0xaa0
>>>
>>> Don't wait for delayed iputs in flush_space(). Running the ones queued at
>>> that moment is enough; iputs run by other tasks free their space later and
>>> the reclaim loop goes on with the next flush states. Waiting can also loop
>>> forever if new delayed iputs keep coming in.
>>>
>>> Suggested-by: Filipe Manana <fdmanana@suse.com>
>>> Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a waitqueue")
>>> Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
>>> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
>>>
>> There's feedback from Sashiko [1]. The race Sashiko describes is real,
>> but (at least to me) it is not as trivial as it sounds in the Sashiko
>> report and can be done as a later fix in my opinion.
> Yes, it's real.
> But as I said before, I don't think it's sane for the flusher to run
> delayed iputs and then wait for any subsequent queued delayed iputs to
> finish until there are none left.
> In theory, a workload that keeps adding delayed iputs is possible, so
> fs_info->nr_delayed_iputs never reaches 0 for a long period.
>
> Furthermore, many of the delayed iputs are not for deleted files
> (nlink == 0), so they don't release space, making the wait wasted
> time.
>
> So having the flusher just run all the delayed iputs is ok. The
> flusher also typically goes through the flushing states more than
> once, so it runs delayed iputs more than once already.
>
>> Regarding the commit message update, that can be done when applying the
>> commit.
> Sounds good to me.
>
> With the message update:
>
> Reviewed-by: Filipe Manana <fdmanana@suse.com>
>
> Thanks.
Thanks. I was about to send v4 with the update and we raced. I'll add 
your reviewed-by.
