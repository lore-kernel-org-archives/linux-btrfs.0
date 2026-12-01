Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796131399;
	b=1yMdfhHenLbzhMVRVTN4TJtbHnwEsOr+y3S0Jdbqz/dA8JIef27FkfumP51TRt012qyv
	 SXZTMxhY4U6IR9EMa/57yRTAcCFWIUPrpX9PgGWnvOEP+ydbP5spLYiuUDJ0QQg5F8bTH
	 D5aMpT0FXEefJ7NmYKeoXdDO2AFi4DfXSi+CurIM9nd8XdcvUg/UXWelRyfpTUbgwP2FL
	 L7dveNktKPeBWEdyw/hPBDN07z4/GKFdsCpo2GzFcOU9iHvQJ1oQIGq1KRHIIjhpWeag+
	 hiv/sVpWp5fpLidyhvZqx2HZVf0yOzWIwcFmmX5DyK1pvXrd5DVUiRaQ4gW23vONhQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131399;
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
	bh=/l9WRHoddJfJFKPKt/vNBHpMtm1OJBFgkOV9dcTiSDo=;
	b=RTGSFe5cSXPWFbEDIBDrb/q2qwVXviTx/gk6n13IgWaXIdFPocFTJDtnCjWHZvCRzZdQ
	 O/gXIZHTdCBWb7Tjgt0Q25aEUlkrLW23Quu2mhQ2JuAv2ybLDugdvK3tVE3Q3JLChnT10
	 qTY+09srefyoF2wlGaSvTe5C709P29Q5Kg8vmE0Ouy7tMUO1Votr2x338MtwsAsNwMTA5
	 d6e/GCWvGMSbq9QrWJwbTnyjKtuCjVJnrJO0ORf6RmytujnH6RTF34s13cJZ43PRlrsbV
	 uD6k7Xp+8JSnetRwxbIEHQYTMntj/niPdFdd9mSjz1tpHw5I4vsB8GOVFzi/GZGWlUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RXxzyv83;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ZizUtw1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774C3606A31A;
	Tue,  1 Dec 2026 13:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=RXxzyv83;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=ZizUtw1p
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796131398; x=1827667398;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/l9WRHoddJfJFKPKt/vNBHpMtm1OJBFgkOV9dcTiSDo=;
  b=RXxzyv83P5JZOjAmYZkiAQtLMpwQ61RWRV4cXDoOpJjonEAOEADyPa0S
   uiABuK+BDE/vxuVOxFMPSpxCpKD/2ls1AVgJ6F7YQ7J4tyAZM1eDuDQ3S
   kR4YtNqmqGw6TCQTe8JrtdVtZM54hZVUMqObfuKsFONvxLghaXWC/X+A1
   lQwk+BBhMO1c6BAweZZPTwhXLWeZ98ALYxuWprAf/c/xU8bCXc3XOPoPf
   dZQ3Bj8NgCeNz3YxGF16m97EdlYgBW2SL6fCUBS6TDk3xCZhgrrjYghmG
   CNVYkto08c4dR1jp63iYxdCQkhA5wOFiHNAfBj7/eSYPxjy6yBXz0t/7U
   w==;
X-CSE-ConnectionGUID: kwn+K7obTeCNTWvCrpZLyQ==
X-CSE-MsgGUID: q4u7hgGWRpqGAdKhvXXBhw==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="162135695"
Received: from mail-northcentralusazon11013061.outbound.protection.outlook.com (HELO CH4PR04CU002.outbound.protection.outlook.com) ([40.107.201.61])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 01 Dec 2026 21:23:12 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GoEmF53lQByrVMYc1SB6MUP8K+5Hh9zryEDJdrr/7gZAw83J+lf93xkB3BBzDYDc5rJBa5CCB5p5FGX9qG3NAZyRyJSCLG82VMxDn3gl3kUa00zkFNIY9+ZoQuJW/8GustEs+pApICZz08Cokvi0o6RdTOialgu2dp7dikMkSrb29frTabveQEohP9ovI32953bjEweuxqccFSCjW89J6nLHu1YBeIQk5uI5n7CGZ6OFYQ1sELZEE/XdBoskZy1yMbWuEB0wugAIdTcyRxfCcRwuiSThCLUUbgrkH60szJJDxyPraq3a1trtxVzLzaXS48jvBaqEnNV31CgnqilEXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/l9WRHoddJfJFKPKt/vNBHpMtm1OJBFgkOV9dcTiSDo=;
 b=rClHay9XuVLJO5+at/ZZ1Mi5IMZR26VoH7KiL6HyYTuvycXTB7R7425aDNdmERdiDsjD92hBhKQ983mjFr9CZ3m/cpO0IKNuDwYNoki57LUuBfVW0zoSzsyZUhmryjtdDkoGyD/8KQYPKSFNQRjyKLgqR66SAx/W/RwdTMP81feLTzHhQcPxKgrazKVN/30ifVVCAlowZf5+DVKpv07vkcMfaDLx86sBYltvd525v4vnM4cXWWpvKpudf4Kf6e/oIrZ5wNgGr0LlAukRIUhN34dgm8ULghskiPUJ5CNKLo1HJDanblpK+Tm1oPywLah0cllcoOBtbwr1nO0Zs/hjYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/l9WRHoddJfJFKPKt/vNBHpMtm1OJBFgkOV9dcTiSDo=;
 b=ZizUtw1pNlDvyP5rdHLPWcj/5DK/mNJe40yYoCYHEATHnR5AVDo9YLvl3mTUYrmKvSTZ9vNeK3F6DQYA20mrqQsDJdTI3nboek+xt21+9UKWhTVfhUIgpIyrGccjcvn8Km2INFl6aZhwUIl465o+ymsAaErpdaAq0ddXzKHSyXw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SADPR04MB559243.namprd04.prod.outlook.com (2603:10b6:802:101::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:23:10 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 13:23:09 +0000
Message-ID: <a6790a9a-713b-4fcd-b63e-3af8f15a3d64@wdc.com>
Date: Tue, 1 Dec 2026 14:23:05 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] btrfs: start writeback of relocated data before dirty
 throttling
To: Miroslav Cimerman <mc@raidlab.org>, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Naohiro Aota <naohiro.aota@wdc.com>, linux-kernel@vger.kernel.org
References: <20261118121631.6644-1-mc@raidlab.org>
Content-Language: en-GB
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
In-Reply-To: <20261118121631.6644-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0203.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e5::6) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SADPR04MB559243:EE_
X-MS-Office365-Filtering-Correlation-Id: 289df9a0-bd18-4218-7f5e-08df4fae3e1e
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|19092799006|22082099003|10067099003|56012099006|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	6hj9eTiGw4McDp0eUHVzgW3Id7XGlAh99eJWL4B5SS0CqyQ9r2rYEtpO4jnk/5Jcl/UXzxEicSgEor5ssDz+BiJFBfK5IX6irMArL/r7hRyzgwdKuVfzTphXyYqKqofa27l7j7yA4OgXIYM+eLPfEkvtIg7JNdzdal2UpcMrmV+toCGQdYDGp4frBxrRRGmmeP1o8xpTkKmkgPxwa/fxwN94hVpubKOrlwHn9UelBjACep++iOOCFtdKT+/h0+/c54OxYpu6FFwfs9qtrG0K7Ga64IuUYEhQz2JcEtn7zghVSiMkqk80yzxe1qBTMZF9sNzRS0+kEwN8TMcl40+h4ZZ9qo5f/YDmopRntjwNP57zeHtrin2/LLQrKm8CARRiEVvz+rmta1vVlbIHnpsVeD0A8/fBDPboKbAWWf6VsUK6YgHqnRUPchHUPVcLsu2ChqJRq+GWALlU0yDBcNyp3L64LNZ+NNksLGsKoycJfYKQtWSv6sHOY/vF7eQeT2cng/vxFGc07s5Du4T/C64aCdsjyV67RE1G3sFXWX1UV44R6GtZCIo1EE1aU2mvVAMmYr6Bb6Q4jRdahx006qDWgaxdg6gTqLCeQwFORVYAIZ9jHIwsuhzwGpCTS+sG64fxMJNM4br9hIan6wYcDL7rMBBfhUEvhQm8lmYzNAYGofc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(22082099003)(10067099003)(56012099006)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c2wrYTF3Y3JBN3lSaVRYOERvYUhTOS9uUXVPUmsxN2MwdFBHZnlMSm1tMkJ5?=
 =?utf-8?B?a083YmtrbjZvdCtQZnRSaHJtYnprQjNLNmRVUG1zWndTaWhER2trYi8xU3hS?=
 =?utf-8?B?V1J3bzloekdmRE5qd0hJUU5jM1FPekI4eWUwZkRhRTVURFpYSnl5ZDZIZ0xU?=
 =?utf-8?B?T0JSekpIN3kvNTNoSkt0V04zakJuOW1XV2N5SjZVTGk2Q0h1ejFlWE1iVCtv?=
 =?utf-8?B?aWpGTWMwZi9adVNJWTQxU2l4MGFQdFZYYm13djFBMHBaMmlpRGtYa1Frays0?=
 =?utf-8?B?cHJNdGg5QkFXUytwNUc3NTFnekFjOVlUYTZVYmNSWlFGdUdwd29XcXk4ZDE2?=
 =?utf-8?B?K0hsTEE2OVd2QXA2NUR6dUliOVF4MjhWYkpYM2d4LzIvbG1pb2dqbWIxSGlB?=
 =?utf-8?B?Qmp4RjhIZktCSm8zR3NTZmdSSWdHQVpTZHJiN0dQTjlURFIwVmFmcU5ZRzQ2?=
 =?utf-8?B?UkpIOGFIOXN6ZFlZY0tienJuSDhiTmQ2elp4cTArMEVobkxNTENRNXRIOXhE?=
 =?utf-8?B?ZVdNbGdPSkMxa3FHSWxxOEU3cGRtc1Jpejl2K2FudUV6ck9Qa3J2RnVsb1lX?=
 =?utf-8?B?SzRocmtURFpNcERkZDBrYUd2Z3ErYkFHTGRZQ2VabnBDb1F3Z3JIZTF4SUMy?=
 =?utf-8?B?YnorQW53OFNHRTBoRHRianROUktqNitTcGx2V2JISFVSelAvQW9HbHZhdXNH?=
 =?utf-8?B?eDVTSE1QRGhLSHQwZzY4MS85ajl4Z2NubUs1VkQxbXRSQUJhdVlEblhDcGRs?=
 =?utf-8?B?aUFCR2NaaXR0TTJRWUM5REZ6UFM3UTBwcVZjRDFPcWtzSTlQUnNlQXV4WGE2?=
 =?utf-8?B?ZGhsMC9aVWx1TVh6Q3VTQ3BsWXBOT3pBN1IrbHBVS2ZGOVJpRVpxd0JXZ1ds?=
 =?utf-8?B?TG55MFNhaS9rVVFzZG1LOGFVbDBLWjJVN2JEMk9ZQ2V1aGsxZmdMd1QxbEpH?=
 =?utf-8?B?dllyUE9ZQVlDVlZlVDdmVHQ1QlBaNEx1dkY1UldpSkp1N1I2akZyaXFvR3hN?=
 =?utf-8?B?WGNiUzBiUkZXSXF1cnFlSi9rTXVVTnpOSmN2MnBwN09JOXJFSWhqbld5cWlP?=
 =?utf-8?B?YVZGY0xqWDZxYk1RZVcxUGtYOGZMTlFPdFkvYko3S1UyZUE2Mi9YcmRFaVpB?=
 =?utf-8?B?WlVPT1l6VjNsWnppYlRBUmJqZGVHTXNEeDdIK29EYkdlY2pnSytVMEZrVExq?=
 =?utf-8?B?VWcrcmpaMzltM2lJekJxY0s1bjNVT2FNZGVvMVVqOWVsVjB2Rk9mbUVMbkxG?=
 =?utf-8?B?Snl0V0FrMmtjQU5tTlcrL3F6U01TeWkra2xiZVlQOVZBWUFwM2lmK0laUWdw?=
 =?utf-8?B?cEd1dUpWYk1RVzNiOG1TUmNMbkxhbHowYWJJdlNKZFB4UE16Zmt1SHVoMnhL?=
 =?utf-8?B?aFBTbjFYK1ZObERER25xWEFOWUt0M0s0TnZyUllDTnFod0UrNEJ4UnU4Q3Jo?=
 =?utf-8?B?ZlVrblpXaG1CeGlsR202MldOZ0tVRU1lc0M3MVRTQVNPNWhibnNCV2x6djFi?=
 =?utf-8?B?bnVsbWpCZk4wSUllVXFSUHZIYlhJUFBoMm0xTXMxZzFBczMwVXpTQzRsZ3Bz?=
 =?utf-8?B?WWY0VUIrdjBoSldvTzJ0ZndISXFsOENkT0ZIMnZHOXVld21ONU1GSjZZdkJ3?=
 =?utf-8?B?eERTRitqbnlmTVIxaWpobk9hYVZQaENwdytpcWdPMk9wTmYzdi9GM1M2ek1i?=
 =?utf-8?B?TTRJak1qOVhUdTFXbTNMMTBMaGg5ZUE1ZndKK3FCUXo5TmE2dUdmNUtkb1Fa?=
 =?utf-8?B?Sktocmk5TkpzSUxaRHR0eFNhSUZoSDBMeW9ac2tvRmltTTJld3l3YU43VlFw?=
 =?utf-8?B?ZUdKL01KbEpiRlc5OGFtamdqdUxqWmRpdncvRi9MdVBqcEorMlQ3czh0YlBu?=
 =?utf-8?B?UHFXYW5GcHRaM3BOWUZzclg3c09PNlB5SUVZUmYxZVg4WEYyREdzajlQRTRD?=
 =?utf-8?B?OWtjSnU0ZWZQdDhCcjc3L1hpVURLTHM2dTB4V0lUeUhCUTlsbUk2NTd1MzNQ?=
 =?utf-8?B?d0laYUh3ejB2clJ3dFhTZkNvVVAraGN0cXdHWlJ6eTdqUWU1SU1MSHpBQTBN?=
 =?utf-8?B?Wmh6ZmhRVWE0bEJnUklkU0lnL09rWE01WFo2OWNFNlFqZytXblNsNnBnZEwx?=
 =?utf-8?B?VUc0Z1k3WCtVU3hlRjlIbDJsWkdaQmhGdkdJT25JTnAzZHREUUhsa0cyS0xB?=
 =?utf-8?B?QnNiYk9zZVoyS1RiZDRRaVV6U1ByKytEb21qNTQwN0hoSG1aS3hXVmNPdHJu?=
 =?utf-8?B?V1RRMG5kUzhyOWxIdW4vUTREMFc4dWlpRmpFS2dVbDlORllnak1kWTFiY3Rq?=
 =?utf-8?B?VGJyM1BVRnRHMG9zRkRvcGZGRkRmZDVENEhZVnIrQ1o1MjBXR3Z4M1FXZ0pi?=
 =?utf-8?Q?Q70lrZoMP+7QZluk=3D?=
X-Exchange-RoutingPolicyChecked:
	BikzCug3EoRXRVRHlScUYEBVmEb0uJZVcaC7VvNRGXhtR/5WPBHvSDPvuUxeJpfBWc6B5ldReTMGWt3pkSeoGacgrVqZvmt2U6KBIaCIbJzabHPLjQl84XU9pwX8+msicCeYnugug9O8pT3u+6Y9Z3WOKpO7vOFE911iFcMALuSzFbDB/rkABgC4ugxRWZvkGB9MZrvlfSEnSwwvOxhEitQWGqIvkJ4ZYHtpEHdia6VvHweB7CxKdWbL2/suXe59TYD0gVDKLckOfJtVDee+jArhegg1bfXfEtILOTPRgyC6Q9N42BurJ54mO2iJMr1vYuraZYgISxhoVlhdC6JCAg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/ro94z8un0klrdE84QbEyOoDa61F1xUidzSMEfS7ICP/3Wmw9M8+5GRwZmOleV0nV+OHeCCqo2T61c2cUUa/czMPM3aTDQS82Z54TQZCR9tB7Ns/N3BGA40/gPc+GXAT2w01TIhfosMFoNJ6uW+evk7+EkNwPQZJWZhhWAjmaIM9PiozfJg5Fdd/eV+azhHvCiHNRwpoJqIDKY43wnDDVi5K4h2x9WviKzRumMWOKdhdK7Y+uucRPSf0joZOGxhjR99ofEOrcRVgaXc7UvgVvea55iodU+urcDKNtt7/IaePMLyUT1DxBVFYRtyw10TxbFEeM/FhSorf/2y5OMAfrhYFzps5KCkA+OzWIUrL6IbG8DR385li3sw/kcOj+roH+tqVfWBz7AxIYuRNTlS/8Mr8/CRqNGe6uZgD+EvKdqmc7nbwN8yPeqwDDiQRYgKngEqxbJ6BvMDDSV97hKO94tXfa99TrZeHzHStFvBpGPs8Fn4QjrAJSIBL2aLHDjajqy5hpaddJLzz6tH51q3EV3fEMQM5wRNoEHq3WQU0us4npMyVfX8h+KwoGCA1gxujGu15V5PRYYWKMz/2iUdFCwWxhQ7KenGosaNz1zl99ElB2QanweX/81UUZRNU9+Xx
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 289df9a0-bd18-4218-7f5e-08df4fae3e1e
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:23:09.7445
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2fLyOnH8nm2ry3OPx+3hZ8YzUFWGqgs7VOWsJUQrjjQpQCsCspAHTaKMTXIo/CNMCzbYPGnf3PU8bJDQ92IKm0xp6ynGp969QtWEqhBoUJM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SADPR04MB559243

Looks good to me,
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
