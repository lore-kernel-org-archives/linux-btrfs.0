Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210710;
	b=azPwcHOsXjXgPX9chcxaqiLBYns0reiVZcxgvN3Osh4b6AUzUrvQ0/5UmU4JVux0um8R
	 BCFTf4fxxqahyj+UiucwO07UdgatX1bXIKw6R3XtEu+OsX6hNou07jPpzUj5cr6HNZivo
	 fr159b28G5eGa+ohGD+Az2r2poFram0DKGH347UTyNyIO9L6b3EusIZr3EBUI4+gMn0U7
	 OG1iQW3SQI+P6m2OKN8zTBNio88VxuwtjIOWbQrasPEka+ITc3iK/COJTxzxefVAcKksg
	 eZ2pc+CuzdP8igwba5xHuPaQgodtEqRLou2cwVS7JBNsl/VRgCm6Ccc0Lcx1r9jGtvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210710;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:User-Agent:Subject:To:Cc:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:WDCIPOUTBOUND:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=14fea75f1jBQE1WraxzrPpIEFj+/LTeqXVRLfbmWRx4=;
	b=w9q61fiN4NmlSs/bXx3il+ZhV66xNGaKCgn0kiwCg9s15j8iJd8GfqVBQ/ullMIo4a7H
	 kymwhotCvsquqwSaFuVGVZ6dWkSksD+T0nQphMloqgNnsHemr/bBVuC/rSf56EXi6x6sc
	 KiCUg07d2MxF8IP+KrbyfRlmCsGdw580UKN8ydhRt1lp1IW/V6eL0FGU0iS9jKDYkopjl
	 HwtR4xPM3OwmlDVq0tcjv/svLneTCF59N8hqB4Nf1q877FfsU4t3nsE/f1K0IQL6c9Rnj
	 6OQOYl+IOkjRycxDTfyp416lW+sP+GGodCAcNc+WlQ4ux90j0eJWFsJuQDYWnzYxrnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iwuQw6yg;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=BNqVoT2y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.45
Received: from esa6.hgst.iphmx.com (esa6.hgst.iphmx.com [216.71.154.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2530606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 11:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2530606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iwuQw6yg;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=BNqVoT2y
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796210709; x=1827746709;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WVfWvL0Uy/HX3GtT/mwMZMsVojUqatM4P4x6O6UUNrI=;
  b=iwuQw6ygDBpGRR7AI9yUxkdtlUadfkpPM+Q2GcgNTDWnIRbe6WVH0NMN
   0gR62by/ZFfEmN1/cwLl2CX92bRHjIoVSSlqfDNqsnqqPxmfoTS3QYXXj
   RXa+KBRaHAJUQlxuaAdfABU2cVpB4zR0BWJVA3y1paIuH8MX5+A2YYuR7
   KkcBaOJHnLs88hnGbBCiD6cZO0ck51CNOCddVNbEamPkiXTzxXnMLQKka
   K5iGoqDWlq4IzoK/uRxghRE/k3g90sM9wwd2ERnub0SicUr7wqkd53HeX
   pFXBq3mCjF4qvVLXgkmGg0vxQGGy7X1RtGEIKHV0iNv2vJg8o4W4mwcPT
   Q==;
X-CSE-ConnectionGUID: 8bHMJ2FsTfeYVjipDAZaSA==
X-CSE-MsgGUID: ycVjZY58RUmAmwd+hI+zRQ==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; 
   d="scan'208";a="160676043"
Received: from mail-westusazon11010045.outbound.protection.outlook.com (HELO BYAPR05CU005.outbound.protection.outlook.com) ([52.101.85.45])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 19:25:08 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wFtJTTBpLuHUee3MwpySfy3TFT1cqK29jfWhoxNOskFv4tMp4XcalxaxCdyExuVX8esGgdufZscznbtQ5txajXaAIT2GjXLGCuXiNOLtF+EQ/EeKeeh4grWxtYQHSXRaX+k0Ez6No+/VKqGhFIMNIml54ETYKnINgHLi2pfcOO4ILmlzvE9+MrdPulEnvcNFxiFdYeZzR/qLkRitfj+laShoOB7geElmpDNWO8zXz8gAzGHAl1S+WgBUswoovxKSqzNrh+BcAzgAQhS6+Y8nBkZbpaRAVoyac4+DMD/6ZLht3505QdJpEkRKnEcKTO4S04MrRewSCXA5ghckmoGlbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=14fea75f1jBQE1WraxzrPpIEFj+/LTeqXVRLfbmWRx4=;
 b=pcgOQMIm2UAkY3SXX6VwnBk2rfEM0SJ5PkvK9XNil9rvXLCOCBBBwpwJ1+/QbBjsE/j1UdZyL8EgGP2St58bg0w9OfWfx/WAob+Ejvhd+NTbJ3nQyZfjmZmBrdbIF9sB1klbnUr7U1YWlknM5xEm36/ctpnTPApFLJJvJhaPxInS/np8O/sa3qN4wlxzaPzs/cPAniYcXrPklClbRQ4tcQEfnPYmdQNLVmbxuPw4xN41cpyBVWvn2FIbOkpVoaRXgXxUfpxMTwznLCzH89Us7/mtkTngYwiWZVh97Dsa5KpUC1PFydTsBCfEyzMZuXztmSxFfU9ufeMtBXPlQDddUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=14fea75f1jBQE1WraxzrPpIEFj+/LTeqXVRLfbmWRx4=;
 b=BNqVoT2yMtKu1lWpExJ0vfhGWlgRuJafHr7L8H1M577JETyWskG5ziY9H2nXMAP3c36HN4W//NTj8EyO7jjVCaLjyixNlWVVTex6NqJKOCTLjYPSip9wRRAZWA9Z3PEJ9hn6AWctT/mZgFvmCSgvBKtg35HdqG9R++eigcn1jNM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DS0PR04MB993578.namprd04.prod.outlook.com (2603:10b6:8:42e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 11:25:06 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:25:05 +0000
Message-ID: <cdc7a953-58a6-4fb5-9dbf-f29f39d542cd@wdc.com>
Date: Wed, 2 Dec 2026 12:25:01 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/4] btrfs: zoned: recover active non-data block group
 roles on mount
To: Dongjiang Zhu <zhudongjiang@fygo.io>, linux-btrfs@vger.kernel.org
Cc: naohiro.aota@wdc.com, a2jphilipp@gmail.com
References: <cover.1795600611.git.zhudongjiang@fygo.io>
 <c543a0d6c901fa781c6ab2db4db102691183275d.1795600611.git.zhudongjiang@fygo.io>
 <c8bf89d9-a93a-481b-a260-b9f4c61a016a@wdc.com>
 <c73e5adc-5fe5-4cfa-8195-f3e96a5e7ace@fygo.io>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <c73e5adc-5fe5-4cfa-8195-f3e96a5e7ace@fygo.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0117.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:bb::6) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DS0PR04MB993578:EE_
X-MS-Office365-Filtering-Correlation-Id: e3ae438b-f10f-4638-5251-08df5066ea3d
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|10067099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261026121527099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	qG4YlyM8tO7i+Akk0wieO3/iPofG/rgWfH3KwZSoXDtNuX6is7YU5PwdVSOj3IJnWNFVbGICrGgc44dRn6tsuoXoxWgG04uEbv/qOD2kFTIbwFS6UJIKQ/K1atwC2U/bxcU5w5z7DnbaAGi6W2PfTMvx1ttXzy35Pn8gw1f31WM8kE+Jy+Mt0wm5cMTmKu6hRkOwDlakTqvqxjkz7JZYibVdir1BMSXSEWyFjdgNJxg4sasKnd4lOurOZweW/fcrSlR1cW0egemsZvCYgZHCQYHuvp0vpU4XbzmjZFJ3aSlP6qF9d4+QHdEEDNeB7c8hYeSGJBwD5S5glsH2In6X39LrMS9vDrkTNiznGse9wroDFiEyv9eAbcd8Ag/8eOyP6MX+GEmEg1A6PfF88DPkfwq7j7zaA0yhV7TE+swpjlomN/fXt6HgkcFZimCzoLOjbSP9DxlPeP80o+p9zKkPjSaS2f4Q5y1caDl0YyJqC7DTB9cIpDhbgOPXq6NpHm8QPFZ+Uz4kWS/J3zv2ygyEt8LlUe205T7xcA/02BSt6rdv9LV9WxbEtvS2Zcpy4eVADPctOB+Gvx1ddRhNmATEaRhtsJAAZfDwL09W2EJNtyMc4s3hMyWMWfWLwJ2ag7Ge9fDery38Rhjnfbrk9KUHCu5GdmP/IwRNN7RIjZsUOlo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K3k4NjNEek9WRW9zeFBVUExQbEYyK3JvemVuZEdNalA3d3Yvb0VDSENwcFBB?=
 =?utf-8?B?cytESk1nVVpNYlNESm8rU2IrVDJsaTgyTnBZdGRsbDFiZUVjS2E5N1dGbFNE?=
 =?utf-8?B?VFBWZUJOQmJKNmVLb0dzck1EWDBZV29OL0pXVjVLVjNpZUh6eE9oVkhOK3NR?=
 =?utf-8?B?NHNDbWgxL1BlZWNTYmxzZTJLTXBnbHBGb1hZdEdZWHAyL1ltNFZ1OHdPODU0?=
 =?utf-8?B?bGpod1NielZpRHgzeTIxdUtyL2Mza0IrMVI0R0dCaWhPQVBnOVl4bm9oZjBV?=
 =?utf-8?B?TEVLT0FoRXhYS0NrVmdLVU9HY09yS3lOdDQzLzk2aHU1MTNwTU1tMmdTS2dm?=
 =?utf-8?B?ZVJYMzRwOFh3N1AraktBc216WEdwMFRQVmRjdGVOT2xCcG93YkJyRjg2QzFV?=
 =?utf-8?B?M3djUEJwL3QrYjg5dVNhdGVPSExzMzV5R2VkWUNvUjkxN0F3cnlScURIaVdN?=
 =?utf-8?B?OEs1R1hieEFYRGc1QnhmTWJCOGcwenNDTEZkdXJhRnBDa3g5VmUyOFcwcmhQ?=
 =?utf-8?B?NkRQL1pxMzM3UzQyKzEzaktjUHpVM3JYMXEyRXZZT0huSVhJMmQ4aVlGZXRO?=
 =?utf-8?B?SEx5TXd5bFgvem5CSTcrQjRwa1NFRWVtQkxQOVhGcUFHWlZub0FpazhncWwz?=
 =?utf-8?B?b1RJMTBSYzZSa1pGRGRMZUlFeTZ1ODB6a2JyRjNmNi90K3U4a2Z1Y2FiYlUw?=
 =?utf-8?B?S2pndVdNYlBZb0diQ0JDdzlEZHhha1lKQkV3RmxMT0VHNUhIejJlbktmTTRn?=
 =?utf-8?B?WUZpSUEyM0d6L0tPTGpRbjNLYmdHNW42RnNKWmlZQXJxN05HeDhqa3BBa3dS?=
 =?utf-8?B?OXFpR0Z1M2IrNzBJV1lqbkRwUzdYdjZBMllkemlVbWJkUERFTlUyNEExTklp?=
 =?utf-8?B?YnBEeWpzRVU3NC9WMm5vTzJMRmNtL0daVzRET3B2U1V3MENUdTlTTGJyenVj?=
 =?utf-8?B?Ny9ML1JqbkJnUWdFYzgwS0JuMXk0WjFnT3JycWlDY01sOUQ3RjJ6d1UzeFY3?=
 =?utf-8?B?dTRIU3g3bjFwTFE4UTF6b20wd3dpa1M3eHFPU1dRdWkybnc5Z01RZkNUd0JR?=
 =?utf-8?B?ZEM3RmdBVFEyVk05b0hkcnRXbHVDSGFPMWpwU1VDbmdtMkxxaFZudUoxSnMv?=
 =?utf-8?B?YTllYUMxQlV1alFnSzd0MGgvbTBjKzFjdURkRnFPZmsyblk3T3N1VVl0YTB3?=
 =?utf-8?B?cXFxUlNmSDVEZDYvOTVMVzZ6MzBzK2RVS0NqNUxkRHJudUFzemFZbkZQOXla?=
 =?utf-8?B?cjJNWWFhWWdoczNjOWZNUW83UVp2TmphUGMxa2R1ajJielNHTkpJNWVTN0Fl?=
 =?utf-8?B?SWtkYmpXeS9yc244cnRCN0hnQzQzK2o4MzB0ZzJtL2pjZkhDWUN0VmdYTGFK?=
 =?utf-8?B?NnNyNHExeFlDZVR4TExBVW1pcWd1bi80Z0VQMGlMRDVFLzRIRldLOTZBNWJN?=
 =?utf-8?B?VE1ROHJBYW45enRhRlpreEJaVE1zMldtYzh0dG9wbkl6eEd6cUkvZUdRUTFW?=
 =?utf-8?B?Uk9xWUszYWVENjVWWEMwS3NubHJXL2UxWld0ZmtEOHE2b2RVd1lwNTRTNUhj?=
 =?utf-8?B?blRRWjRtSFR2MlZwM0NOZHVIM3BQTVc2MUpEK3RPN1BHOVBRUEl6VmoycE1M?=
 =?utf-8?B?bnJvclQzZ3RrWUpjTk5zZ2Z4MFk0c08vN0lXdWtEeitaUldwbC9HNnZnOUpB?=
 =?utf-8?B?OFhKdzdaTHNnb0dRdisxc0JCU1YzZEVJQm54bXBFSjQ5UEJRUzF6MVhmOXlS?=
 =?utf-8?B?ZVd4SjJxV0VtcjBldjREcklKQ2dkOW1jQUxLZEg2U1gwS0dvZjd3eExlb1d4?=
 =?utf-8?B?VXp3ZG00TGg3QVZPcmtDcG45QlhtamdDZG5Va2JXS0ZJZVFGN1N2K21wT2dH?=
 =?utf-8?B?VEdTaDJNSXlsSjNRc0ZrUkxrRlc5MHdhUmVUa08wZ2I4NFBhK3poRmptdzFT?=
 =?utf-8?B?b2QxVWxhMmN4dFk5RTJNZFRnWkNtaFFqOFVjWTBXL21mWk9JUFZ5NFdpK2Nj?=
 =?utf-8?B?V2pnM1NINzkwYTMybnJDeTRLUjZMeWdVcnJDZkhOcENjMTUxbGhlVWpMSjBD?=
 =?utf-8?B?WDhjLzFPTURWN0VuZm9BVW9kRk1aTDJkZEJvdUwvMHpQVGx4R2Y2VWMvSGU4?=
 =?utf-8?B?cnlTWDEyTWxxcWNEY2RHdldxanFwdmEyenA5VTdWMXBLaEpCa2lYRmVicVRL?=
 =?utf-8?B?dnhTYmFhZnVWa1ZVMUFHZ3U5Q0tvSXNXZS90a2x5SHRmejRaczh3NjlvNVZ5?=
 =?utf-8?B?ZDJEZGJZa2pHRjB4OXBWSVVaTkNnRDdwSnFDMTJ4MzI5b2tOVEZqYXJJV2Za?=
 =?utf-8?B?K2pzWkd6T2V4WHo1cmIyK2JWV09UV2o5MFh6WmtqUVhCTFlJN1lDZm5DbUlu?=
 =?utf-8?Q?ctrqLWMf0bwcRbwY=3D?=
X-Exchange-RoutingPolicyChecked:
	TgvTUGHhwjfl8yxVzWPHvIHEb//YyDe7WXfEPr09Iuyltv3qDPvjmGD5DNTmDNka9qqxlq2BWUFWMEAWtWibTO+S031NaQIcjZseWM29sjoq3g7vLezfZOFhP5sIfjpHshJySjC72pkJ5uQGHq3G1dbsv45VQ+zmBHyutHfqzGENiUxZBzBf2XKijvLuBZ4Qw7d+Pl8p0HT3/KH7lU2Pc2j+uSQpWvoHtwNgDVDx7yLq63djso5HUNzq8z0xMi3Y84ZYQSSdJJRavjXokhV52buQgeJ02dFMcJvlnZ/Zn7BqhacmKwhFVANvvITdpQyX/Z1dCAbbL/m53AU6KX17IA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nEjChIaqzwnOcWdMcMNTuY0KwsyHZI+O08/kyAuDvgsARItf9gEdYk4wc/zcNBtrK0fe7Q5TfC2jDA3vjmw44h6ry794sjioQngAvqwt24f62jx8TZjF0C3tKw2xJ4b0veMV1xyFhTbLIsd7N8GXEb4qmFU2OhNGVyIStvIPDUS08iP23fYatHee7Qm9TSSUYt2/5kdAjQj2MEcXoZOo9c8bhALWCiF6tZ1WOLabLjYmvz2mgTbeKRHwiK2q4hQou8EloYLC3I89uDSOgsOheejaNty06oVcmRmz+5Wm7UKB4qLkRQeHe8OqFTGulw+CbCN/SFizi4rHwMW6iRTjNs7sTbCO6FargBf5s3nRCQ5Jyv943hJ2Kz1T7UPuaoFO38tJmX/twX99jiQCIX0L8+4cPi1Mc1HT78uwEunukg/ecOROwLJ/bwAJOEvvpsG3ikfn72imbXXmA5RmXQEffHzzNo7/RC2ZJg9lEZlasixeQGNf2j4NDBOJVD+tW5e4BELuKrnGTtAPT/B2+FKt0UBZscDSh4OhNfDAlS905Mb3oDfORmm05tehxE/8XI8WpeYGaUy1rK50GHWZvngohnRcJX1///xQX1/JRgmIbM2dkxvOjhveClk4NJ8gwTsg
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3ae438b-f10f-4638-5251-08df5066ea3d
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:25:05.8533
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GykX6YZyLKpLrRa8lAoWIfipBtkliN3HnuIlAzdZPfYPZ288woLaWpansR7D8TlBhFvbQJqMzwjFMK+SdxR7YamPzGwmW6mq+ptFD6H0pA4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR04MB993578

On 02.12.26 11:16, Dongjiang Zhu wrote:
>>
>> Sorry for hopping in again, but can this be reached with a read only mount?
> 
> Hi Johannes,
> 
> Many thanks for taking the time to review this. Yes, this path
> is also reached on a read-only mount, so the unconditional zone
> finishing is a problem.

Thanks for confirming it.
> 
> Your recent work overlaps with patch 1, and I also saw your work
> on offline recovery for extra active zones. If you're interested,
> please feel free to address the issue described in patch 2 as
> part of your work. I'd really appreciate it. Also, many thanks
> for all your recent work on zoned support.
> 
> Would it make sense to submit patches 3 and 4 separately for now?
> They address independent issues.
I think a v5 of the series will be sufficient. I'll review as soon as it 
is out.
