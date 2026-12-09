Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815799;
	b=bEQqSmyfI222tVGc3zle5coSh6d2o9KVguXyRvAMgE2C/Q6vjdJxU73RgrkmHoaXUc+g
	 PjbrsELTrHB9Sa9p+38A/i93+zgvxv9Egypom+//FltSfWi89s9kuc6mG1moRyttKJ7AS
	 w9/fEalwBSF3rcDepT4XVTXlp8yKbUb+sCaV7XQoLKoyjmd+PGvxfXc71m1QI0Wd/zEts
	 3OradplW7/dl+uXJ5W99KgktDSJHnM/JG5DJghtBC/HbYJiK1qw89FrHYXIOLjZrb83WM
	 zBykFfmya+2bDOaE8qCSR8uCj/K4uKgVcD/L8mACwB82kBYvCJeR6pxnoC+SoVmQlOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815799;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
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
	bh=06dv0AuF+35xeocKO53V4638W/xUNb6JLPw4tDiKelE=;
	b=FxCw3ULHoLA+dyEogXhJeurOjk3MXmp7/hS3Mxt09LWPDM1MTt223tdH+h53110dCCAG
	 z+iPh/+swnw0o9kddbdPGNx/kMlKx5fh+JzsECIxB3i7wf3xa/FrVKahAFWCJyutAdpj/
	 NQDFS+i7zakePusuDTJptO/v+BPpGA6sfv/aZDpMTWl3ra7KywTHjDWt1t/N5Gx8qplNC
	 qUXnIO3e2Fa5tEE65ZIN4uc/nKDJPj1vyYs+03FXalIeDDAijFjSac/eGLspsXChNHt/6
	 dukISq7j8lihbDRHulQr1iJkj3ftDdUjEMbRHLKvKghCnJLPXf6roOlQuXvL5Qua1BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PEK+kybU;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=QvYWtxik;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6286A606A334;
	Wed,  9 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6286A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=PEK+kybU;
	dkim=pass (1024-bit key) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=QvYWtxik
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796815798; x=1828351798;
  h=content-transfer-encoding:date:message-id:subject:cc:
   from:to:references:in-reply-to:mime-version;
  bh=2SmeMvXavsSJ3f8Zgl0w6Bb3/WO36D613U66XpcGmX8=;
  b=PEK+kybUOJF458OwCgSDgX2INzNK9VNdwpoAYsI5umByWxxzhYwJ3cAi
   HurO5mGVcECnL1aoNP4NCzbji/b3oKn/RnHu9MHFXf65uf+CzPtH+Sxdm
   SwDFDCvuJe90KE1wXlWodXC+GC2D2Hi113AvtnilkkChhQm2q3hsFD0n1
   FO4uNhSWf5IahOdItO9qVcmcOWiyCOwHi8tgLG0NTfnPhDVzeQBU3PUbA
   ADdT/0v4EXqFi2m1hg2lmrCVFbtqH+jwNNFolph0BJgL2vSNqebCQiMTN
   a/DXHA5ZERl1FhGHe88edmCGMT1LkaL5Pnw7eEvLknk9AHKNzvVZkFHFd
   Q==;
X-CSE-ConnectionGUID: EtXD3naFQoidVVsBmRZ8dg==
X-CSE-MsgGUID: pyPpF9E6TCiaoHuMR8kDEA==
X-IronPort-AV: E=Sophos;i="6.29,87,1794844800"; 
   d="scan'208";a="158630877"
Received: from mail-westus2azon11010061.outbound.protection.outlook.com (HELO CO1PR03CU002.outbound.protection.outlook.com) ([52.101.46.61])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 09 Dec 2026 19:29:57 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rxmxCzioDktw5UEqBd0l3R/4nF+8h6yspVRy75H62OvQhmQP1QefiaJ0B5h8gnTdKOaYlmLPYsHz1/XeYhHv64TDsgOBw2UpB799iCzfE9InX7x4vazHbljT4hi+prG8uL3uepSnG4RiQ7xDQjOTLME62fXZwFvD8zZe7I9puN0I4bjjrukELBXTPaLz6uq0fYzfJshgXzHRTj8x7+1D+RoWAb6jUUAjBsoIvSTJVehpQuZHO2sa3Sc+5eeXyo0/RR9lQL89DzftorWOrWncTT2gUE3i4pMdSlvnTqTJq6hncexMO+qVILFytRJax3mHpyaYBV1dCB9W/Js9S+MWKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=06dv0AuF+35xeocKO53V4638W/xUNb6JLPw4tDiKelE=;
 b=v6r+6+fgmMRaiFOT3Exag+VD1bYXxj14w2/jjaoh8KZvXbfDBXfwh6I0R0mgJalFFmnEUnmOH2OKAvC5BF+FIeRs9b4q8ITAVOrzP5yqUj3NZ2K2/dKPZTpR1JK2eLH0zdDCk0bOHO2eqe3xKIalVrz4jsrAMEqMDP6yDuDBOMwpin1oTOBws66LzB99IXKSJnMlVD1GoR0w9FhEnY1XwyJsGn1Y3Snd6CirY1kUzosIF4wVXpxloKeBi6Xqnhz2cXn9RUUwTuCgtz7ZahpDZhJTuRqKmPmROfF+ZbVy/yCAwhakrg51gGBMYQhsAp8sqLwS466fon/9T4159tj6hw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=06dv0AuF+35xeocKO53V4638W/xUNb6JLPw4tDiKelE=;
 b=QvYWtxikHANWIgfbXbKp3T3rSkLnXPXOIru/c7MDRd1WkZftMZHfhZa+Pu8GlM0zZSuM0OHsbBjKW2vkQggGo1g0wOvc8jZ9AV9JwRGdOHWCVDDozBWoMMEzpDkqX9U5tvTdTa/5l7yvfR8eOXxtHpORcMHfMppucXoMs5XTA7s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from LV3PR04MB9258.namprd04.prod.outlook.com (2603:10b6:408:26a::17)
 by IA3PR04MB9677.namprd04.prod.outlook.com (2603:10b6:208:502::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:29:55 +0000
Received: from LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2]) by LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:29:54 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 20:29:50 +0900
Message-Id: <DNG61EJXWCTZ.15ODFZIOOLZBE@wdc.com>
Subject: Re: [PATCH] btrfs: zoned: fix double zone finish scheduling
 detection after zone reset
Cc: "David Sterba" <dsterba@suse.com>, "Naohiro Aota"
 <naohiro.aota@wdc.com>, "Shinichiro Kawasaki"
 <shinichiro.kawasaki@wdc.com>, "Filipe Manana" <fdmanana@suse.com>, "Qu
 Wenruo" <wqu@suse.com>, "Boris Burkov" <boris@bur.io>,
 <stable@vger.kernel.org>
From: "Naohiro Aota" <Naohiro.Aota@wdc.com>
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>,
 <linux-btrfs@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261209110825.3146631-1-johannes.thumshirn@wdc.com>
In-Reply-To: <20261209110825.3146631-1-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TYCP301CA0054.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:384::12) To LV3PR04MB9258.namprd04.prod.outlook.com
 (2603:10b6:408:26a::17)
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
X-MS-TrafficTypeDiagnostic: LV3PR04MB9258:EE_|IA3PR04MB9677:EE_
X-MS-Office365-Filtering-Correlation-Id: 849f942e-f9b3-4eba-51d2-08df55e7bf73
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|19092799006|10070799003|376014|1800799024|23010399003|366016|11063799006|22082099003|18002099003|260925021911599003|260925022911599003|260925021311599003|56012099006|10067099003|261022105027099003|261026140227099003|261022075727099003|261009223027099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
 DQI8cz7FPO6GbBM+QNzee/I+viKqt0SIIsgSZ1OrzjgQu7ow7SJeZtegPTUgf4XVQEVxiuzJqs5cqTTrLrzPfYD+W6qjo/ZUlKsrdFhq6Dx4D9v28h51axbKHIYucmJ7PRhjTTduodBpweYSc3LPgfrijC0O226rKHPHnXzrQn0UPnfIyhKOt3bmLKdAsI0MlsGnWdIz0ztMh0O//lyfCLb/jbJi1TovqEF52i7yymoJ0I1jlQ6IcgAuJPo2uwC452quEXdOzTfdRavaPBgLwBv1oESrVzV0vCahpg7ly1nxBYRd6q109IxSrY+kpSdDKI3aeG/sDGDzc68tN64JQ9jNZ+Q6b9Rxz62noo5NJeYrRBzuJM1zHq+kYXNgYSC4OUJDiw2zpBOFa/RWEMwbeGr1iVYmQq9CBPa+UWjoRTVrOCPqt8tJbbNOh7tf3+t5FB4gp0hvbnvQyWewEhrH29pTSRPu374y0WfftLNagsBwAc4vqHQ2Scm4rGUqWU2JKV2EX5weCL2MCVK2y8S1GgPFHY7XiCwCWSIWxi0bfDBtR4RiiJcIuXXtpYbasvU73+fb6PLqI7COzdK6u9b2ChhFk6bhUJAOIRU2RawSqNuvPwQk7mwxG+ZLhg0FPRUaC019T0emirjrBQfAmkZ2UZgcySdn5qDBlootHOviOB0=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR04MB9258.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(10070799003)(376014)(1800799024)(23010399003)(366016)(11063799006)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(260925021311599003)(56012099006)(10067099003)(261022105027099003)(261026140227099003)(261022075727099003)(261009223027099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?NHFMc09sQ3VKTVE5VDNXNlNMeXFhMnRJNnVxNUN5UUxJQTNuNnNRL0UzMGl1?=
 =?utf-8?B?akRGSnVWMXNDeVZXM3RKZTV5U2s0eHIyRUFxYlEyMURyeWttUmZ5RDUwdFJj?=
 =?utf-8?B?WUJSdGNEZ25tQ1duOFpocFlBS0JXdDFiZjViYmx2L2lmcjlKRnl3SVZwQjBP?=
 =?utf-8?B?Qk9JMzRSVUdCQjFCaUhSSDRpUnN4VlVWemU3Ly9kZzUyNW5QTEFvUGlsQ0R0?=
 =?utf-8?B?KzZzd3NhWnJGbHlKTGx4cnQ3clY1MFJKeHVMNjlHNXFXS1NlZDVtSm1XamdW?=
 =?utf-8?B?RHgwYVZZaC92aWE4NXN3bUpLY2RTRk9wcWpySGNGLzVOTUM3S2lSc1AvOVI3?=
 =?utf-8?B?MHNNZFdCdE9heXlhem1OOSsvMzJ0eTJtNzVnb1B1VER5aXl1alowb1lDeTAr?=
 =?utf-8?B?c3hKcDBRYzR0U0krbmM3S2lZQkhvWDdvdjhsUkM5cHhPUURSdmY5dzRDQVI0?=
 =?utf-8?B?ZzZuSU5WZHNueXRHYzZIK1VOUUVraHNkL0s0SmROSXVvRjNscjcvOWFtUzZC?=
 =?utf-8?B?b0h4U2FzYllkY0xUMm5HMmR6M3R5RUxTcGpLZ0JaeUh3U1RSQkVCT2c0RThx?=
 =?utf-8?B?SlRHei9UYkZpaWsrT014ckFsTnlxK0R6R3haRlIyQ1BjYzVkK2hrZW5halBr?=
 =?utf-8?B?U3loNzNOVTl5cGlDZzlJSkNIZ2JqYktnUUliVUhjOGFkVUIwRXFpNHE1aVRq?=
 =?utf-8?B?a21ZS3J1Z0Q1amx1RUJuZGJxZ1hTYUZlWVBBY2k4T1F3cmV6TU9rVGhFZWNw?=
 =?utf-8?B?aXVCRVFkSDBzWHVsZDdyQWJOTGFWVWFLZEk1c3VMVzZyVGcvV0dUVExXWFBK?=
 =?utf-8?B?Wk5LTHlwQmdicHd3VUVvTVN3Qm9XbndxWWtBYXc3T3JCaUdPNGkxVURBeHVD?=
 =?utf-8?B?MUtQSGN3Q1ZhalB0RmRtd1FlNUs5YWlROHA0RlIrb25QN3JtbHFNZDZIK2FH?=
 =?utf-8?B?UzV2eVpNMHNTbS9aVnFCNk91b0kyWkFyNGMzVmsrR3FMdktSUTJ0dUNkaHlE?=
 =?utf-8?B?L0Z1QmJmejNldjcyQVlpUWZlY2ltSjFjNTRxMkkyci94YmVpak9kdDB4U0p1?=
 =?utf-8?B?dGxNRHduNWFKcUhFckFKb29sM1JuWVVRaEdQeGdKMFl0UUROQlZia2NSSFQv?=
 =?utf-8?B?U2tXS3B1dmtzZFFkTitnRUFGbUh6c21NWGZSbE9CMWJnb0tyQ2tjRUpQWk1u?=
 =?utf-8?B?Qm9CN1hEQndZWmRDMVpjb3pYZ202dFVSa05rTGIrY0U5MWdvcWxubi9LWEk1?=
 =?utf-8?B?a1h0ME53ZWh6Y2g3R0Q0N0poQ2k3ek9INzIyS2IzYU1ia2RObVZ4SXkyRTUx?=
 =?utf-8?B?NmlSZHlMWFdnZHNUbUtiR3NzUWZhVjVEWWVNOTBlajRiS0VPL0t5R2V1V2xv?=
 =?utf-8?B?MGE0QXFacmxQMnBBNnJJeXluZXpxa3BLbkd0VUk3VXErNUhoUk84eU02SGZK?=
 =?utf-8?B?ZXFGdlJnbzFMRE5CaU9BNzJlUjJCV1QreFdzUmY1b0Y4ZWEvUTJsUUU1YW1Z?=
 =?utf-8?B?cHhyMlcrMzRvcW8zR1JCSXBnalQvaU8zVFhmUkVHam9aTis3VG8vcVh2V28r?=
 =?utf-8?B?aUtnYktqSFhsY0xzUWZ6aGZQbVBWdS85cURNWWg3RC9YbmM4azlNUXBUbkJz?=
 =?utf-8?B?bURIOVFhYkx3SXY1VTZjcTJld3hDSVl4TUc2U1RRUGEzWUF5NlNzd0x3NjBW?=
 =?utf-8?B?clAwb1hJUEthUVJqY1Mwd2tSUDArQ3BYRWxNa2xWSGdhZmIxcFpSZjFVcWpS?=
 =?utf-8?B?OTlxMFI5MWFJd0FNSlN5ZHlhSHpxbnpDZkJNNm0xcEIwS2FBUDE3QUtJMGNz?=
 =?utf-8?B?QmdBRHNtTVZmYnhEb29LUTNUdStCSTVycHRDRVpiMkx1aVI0RnpQdzRFZktt?=
 =?utf-8?B?bkJnbXlGL2pLUENQZTg1SUVTOWFUeXI0TUt0cFhYVGtsK2NkaEw2RXlXTU15?=
 =?utf-8?B?NUJ3Y3JSbkZXeFJxcW8yQ2FqNWtkeDFzZHlYM1A2K3VTeGZ2YmczcW12dUY2?=
 =?utf-8?B?eUdtVHhBN0Y1VmNlaHJEQW5vdUNsMmhXQnpVM012UERRNGZWWkFsOGdsWHIx?=
 =?utf-8?B?ZzU5cFh5UTAva25XaWsyNlpaNlFZTnZNVXArakthYkgreGdUci92a3dZMHJy?=
 =?utf-8?B?eUZ1VkxsMUJRZStLZ0t5Z1krdENDRnVQZVJOTEFnMVZmVmNsY2IyT2JyQkEx?=
 =?utf-8?B?dWpDVVRiRzFQelJNTkRNRzRwWkJTdkhSMUVrWGlrc21LaFdUdC82dmk3M2E0?=
 =?utf-8?B?QW9ILzE3KzdqNzJvSnNJUUxUVDN4c1RMWFEwNUIyR0dnNjBNNkNHSVcyTEFT?=
 =?utf-8?B?dm94blVtWmRuTmNzampTY3JKMkZ0RXZjY0pNNnBuY1ZXaHFsZ0FoTlBGR0Ux?=
 =?utf-8?Q?C/3TDkkgxze6GYOlcSjmuz8G0WabwFCE7rZa5M3RSNm6o?=
X-MS-Exchange-AntiSpam-MessageData-1: t9GUOjgzsFwVGQ==
X-Exchange-RoutingPolicyChecked:
	Ko/LuUB/RQF+sesIdebxOg00fn0W0Z4msYEcBim/VmVNehIJUBd3SPWxpQ/dPR4PpzYUPUXcXppgA0kNwNMjpJeJduaxPEC9Oa8A9hKNxiKBu45yXbwVDMhRN7XjD9KAuY45FV9EUO740gi9jfDxvON80M0Xq4WqGN0m4R38KYlyL1pXqZbxSCvgIDVJjQYRDMNv1QvGobbHD2GZ90V1T/+u3NlNKQzIZfplccNPabZWGdGOUGK4R39txAcoAySQ72h8WaRf7mQiOH+fvQF2z/KeA6ynKvXN3zY5ht5vYtDA5VmIUmi7fZiaxNSR1bJJLMNIsLwyidQGCq/VnDgDHg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mt2DoUzSFCQRg/Wy1yoNl0EVbvYClO7CfBYNuKkz+WsdiUh7HsbGLVGyFkEAmPcYPkRsg5h++n4hLEOZNFMCVgaeslhfo28jKuZFPmtut9209emR8aUN5v0cR3zinHoYfuZubq1uC8qMzjboa/21j/avMNTMW6gyuT9MG3Rve6NfHb9coxA6wf42BtJvbKOGy7RABsLhOaA7lKZwecLpRtekYoA2fR+fPU2YfOgquDdJaDowpr92qdFQhx/lWGtD3v86yN56lZCy5jlWywcUWyOJU26OceL2nWyU4gKooF/Osr53PWg4LXMrh++vy8B+XA9pYh/jUFx3JAYK69SqGvL9XINczFfBOrGZd9ZoYPXlobwlrq0i/R9jKF8NAII9g1GIqP9DB1IsM8R9+DDLaGgZ8BcTDNdJfd6ovNBSePF7KcK3V45hOnMq0e/mYTvMl/37Bn/Bi4MdE8pq5pJaYpYZBWOGwCpeKkmg8dkArX4gpWdZLmAVWZVvCVteZVkYAsIwNO5HbooptNaIl+Sh2p4anOIUAxWy22eziNMCDQA5b2yHeLxZ/iywGFbybNq5roe1108rZ3wv3AFvlLUYkJXkcuaOwAuCxo53NCTn2Aq+q1u8fLpOQR2VgCVWvp/F
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 849f942e-f9b3-4eba-51d2-08df55e7bf73
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9258.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:29:54.8994
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3vDXbBNGHEetWqvl/ZmmP6l9BTDhVFAoaXy6gmRDC9PxShLZ6PKUXfYKtGh0IgyAX2b75P52f6EyV69NfnhVew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR04MB9677

On Wed Dec 9, 2026 at 8:08 PM JST, Johannes Thumshirn wrote:
> btrfs_schedule_zone_finish_bg() detects a double scheduling by checking
> zone_finish_work.func, which is never cleared. Since block-groups are res=
et
> and reused in place by btrfs_reset_unused_block_groups(), filling a reuse=
d
> block-group again trips the check, the zone finish is skipped and the
> block-group stays active:
>
>   WARNING: fs/btrfs/zoned.c:2957 at btrfs_schedule_zone_finish_bg+0xf3/0x=
140
>   BTRFS error (device vdb): double scheduling of bg 8321499136 zone finis=
hing
>
> Use last_eb as the marker instead and clear it once the zone finish work
> has released it.
>
> Fixes: 453a73c3069a ("btrfs: zoned: reclaim unused zone by zone resetting=
")
> CC: stable@vger.kernel.org # 6.14+
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Good catch!

Reviewed-by: Naohiro Aota <naohiro.aota@wdc.com>
