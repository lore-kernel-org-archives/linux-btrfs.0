Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796202248;
	b=H0QyPZI5tXGPNTZ/pbYP6+Qn3mxIqNl5WR7llrAv7a3j5aixZYczDfZS7Jd2srRf/OPA
	 rFDmALAAXfYfc2Uhj2tANtukRZOl6mNRRL18XeqyMOpVN9gLzpRmRPJrVqMwsmXC1W3FT
	 deQ+qA5A+uk+ZBsu0uuTtW+jnm7ufLBwFOr6Xg2xI0Wr8L9fKrUhxLfqC16wgsOIzUIks
	 txdRw/t+QeeQo3I4T0BrPTKrDAXF9Bevgj+OrRF/Ja9W09/FUInuwjlIxxKPgSnV5J1v7
	 mZ690OrfXjE+6RW4AkbhMhgd4cSivZzKYREfPJ/Ajxjr+/8RSGpCtmxDpP8cR4cHYjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202248;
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
	bh=KTvD+PY6/J40GMrOlvaQvLEmmmf7rmuPEe7codku5fY=;
	b=BekGYzkcvUa4CjWPQpKjH0BSwrBenFfLn7MPbhT5K3/pxrP2DTyBC33bCWuxFK5nMCz5
	 00WKuLEiNZYAHaUCUZpSItA0juGZmj7iFFv2vXiehZCtlWiELu8bJhKYCQ9qXQdKWaITG
	 zewhgSSu7VMnBjutPaYuND5bmYJsv16QnfFt+Zn3dhXpTGYPWNCSbtHx0Vx8Lh2O8tX/u
	 BxanZwL6YnZ6u+vjAIYCuwCjpiWqPPZm/Lo47xz/hXJl5Gu1PVv/L+HYGV1F4AkzOZF8H
	 B/CwamumXD6dXPvc0miSKWKXReLjxnvNZG6rFtEjdnjKu+VxVhqwT4CHS4OJv3dAy8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=laaVqRP8;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=it+sGEwd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A30606A339;
	Wed,  2 Dec 2026 09:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A30606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=laaVqRP8;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=it+sGEwd
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796202255; x=1827738255;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KTvD+PY6/J40GMrOlvaQvLEmmmf7rmuPEe7codku5fY=;
  b=laaVqRP8RA/z8WMISjorQ+iDSOd/G5a6OrApbgu9u9u2YwMu6Fs5Cin+
   81RvavGDXxjXWLxhTLdn6ucFbSQa9GD0yajKLeSl3C20UYlAxstC5yppQ
   M/+HkYfejZDww0sMcDD2MWjBEmdnvRdYO9cts8AAIVl40/KuS0MIcclsH
   fgLuLrTX9qBpV4Ys7tbUoHc1YjZVuXIwc3VEMqyGFFPUnbXr148L9dr3V
   GL541jTCkFVAQkzNa5oZUaXImowUNQQ2KtHcQOIJwkqmqK1wHWzXaID3G
   Z96p2glqX/tYLv+cwl5BimuMvz9AywjQnOfFUwEMuKR9246gOWwUCwnxe
   A==;
X-CSE-ConnectionGUID: /e+UYy5oRKeoQLJ4ndoQPA==
X-CSE-MsgGUID: HYHCE/IxT/WqVCUfXIOgaA==
X-IronPort-AV: E=Sophos;i="6.27,246,1786982400"; 
   d="scan'208";a="158046183"
Received: from mail-westus2azon11012043.outbound.protection.outlook.com (HELO MW6PR02CU001.outbound.protection.outlook.com) ([52.101.48.43])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 02 Dec 2026 17:04:09 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DoaFJENdJgC9bYYX96wi4BUsURkmtI1ZruzZIxs9R7BNZH7DDa0pEAtjxnVQECLlKX8QJ8GWLvQIJX35W/WwDLjjPIc20FU88v0hMMTUuV2f64ZhtpAi8qlXEmiztms3Un6721bzWQOj5pbEgqLKE5hsPDImzAv3TRpY9Atn0aKAaJaNtFBFt2PYKn6+tKQTN0regK4pyyZPHqSDRwDtAzV8mmEo+/KnQ/0AeeZo/mgIxwkIP1BOn4V4ogEYzwru3k5A1AuIbHOkkglAurt4MCFUuD+EqkK3PXN6OxGusE2G8n9r/5LzvFpeQcWnccjr7y54Qq0tps+gdtO5K0ccpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KTvD+PY6/J40GMrOlvaQvLEmmmf7rmuPEe7codku5fY=;
 b=kRHKJK/spS6owhGXs+uU63D3AigsDuVA9WQaSHRA0wxNNNLVMUETzTCsOzGVEkFoGNr+FI1JrImjoE/gfBytESoirOdSUnO3u3UpJtieRZYPeWr0uKChEzA60VHZ0+ArpBXlP58gmNY2No5lfl4RmLVKRxllQCnRuqYsIfP3KvhlZjyfD8+XPJSfMLVs7SrU+UVPg46XxXFduIPs7j+xvJFiox0Z+bL+KAnOB+xIJ1ZqhMDssDuH4YF9266o8XMLXWLoUQgCNj4aVRw9k4uqKH1/4mtGyg5f4ChC2iEhN2FMENeGZDMjCmeuyXIjsHj82u+4JfaAumsFV3dg6lM2hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KTvD+PY6/J40GMrOlvaQvLEmmmf7rmuPEe7codku5fY=;
 b=it+sGEwd82P17kULHf9Yz9Bmp0GNETo9bZkjGi+SjP0aPIjPv0MiyD4V54HdUopNL2n7N/wiEC8zYYWJ5y5HtRa6vJ6uA0OSUg1I6ogLvid88FjixwJZozeJc1WLUPUo+kVyAfZgxAkjJCfjQb2pemJA1r4wjnG6n2n9SZ4aIbA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by SJ0PR04MB10255.namprd04.prod.outlook.com (2603:10b6:a03:400::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:03:59 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 09:03:59 +0000
Message-ID: <1a31b958-3c1d-4788-8055-bbfa46ed8684@wdc.com>
Date: Wed, 2 Dec 2026 10:03:48 +0100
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
X-ClientProxiedBy: FR3P281CA0092.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a1::12) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|SJ0PR04MB10255:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e2307ed-07c6-45c2-37c6-08df50533020
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|366016|23010399003|1800799024|11063799006|10067099003|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	QxhmoL9NgjYwEdc8Anm+gaQhLb66nWayo/PIeQFMzoBdq1+Z6qEh/2NnQidntm6+Wt8Qi8r7XMcz7rgnsEAwvk/FEcin6UT66sjVnit6YWX2wpV7x6dJ4UjOpKWe2ohK2NC/8mfBg/MZCsmxlPWIXjIP+cSbcbkZ69WerjB7Ge+1yopB04F2mQcJq+mI05iu2S2MTfd3JUIESScr059xXbbR+bcZLdK3xy371FBzmxt3j2vny6ZpOMtKzfuYBCqQBpTQ2juCTuSJnH4Kh0E8Y7QdteQuwPJQ+okl2cUx+dYhwb4U2WN1Ax929EBhhFHWRiP5NFT+JE/sfmbhjm9DSiIYmY9Smq046dXTGEzLdquBAgPwWlXcsXiXc4Xe8fHvmCWV/+O5YpLqwZX7F9kJRpvBZruKMvI7YkFr06eAq/l0+MbcsJnsZ3k0ZOdPEK0zBlEz7ljbggMhbbTJab/3U11uffFITX86oQevA6BMlT3Oqy9izx4iwK+Vg+Ji7yZOY49E2QHxr+Hxs4P5m8niSe1jpNkHVdmNSM7OI9eCrX05YK/q7kRpfrQSgE9TjPSEN39GASSVSiWjSPLt3KGierOJQwPuPn2yvD3LMlzGpRgJHavDAPcfQJ18Is4sXL8qatOHEFGHZp/Q4T2TEOWziMmcvMxMIHDhRspQQkfcWow=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(11063799006)(10067099003)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U2M1MzlDbU8vaWZ4V01UUUdVbFFaRG0wUHJSQ0VzUDFGYVpNSFphaWhudzR0?=
 =?utf-8?B?WklUc0kyNkhkcUNiYWh1VFRlM256eTR2a21lVi9SeE40aGEwRDlRSUdOQlRs?=
 =?utf-8?B?T2VxbC9VbVVzK3ZuKytaR2JRL3liV1Vwa3ZOVzRNdFhxUzRORTI3dTJtYzhj?=
 =?utf-8?B?c1ZjYTdhbUJFcEJXcHVkZEdhb2tUazNXejZPRENVY094K0IyOU1MRWRUK2tj?=
 =?utf-8?B?ejRVanRTbW1sUUVNQTBNODltRUUxUXdBUmk2dzhINUNQckwvTHFneSt4TnJq?=
 =?utf-8?B?QXk1R3BJVy9ENjgrRUZ2UU1zZHIvTEpObExaSFlKRldac2pFbzVRZ2tlTEZ1?=
 =?utf-8?B?OE9QdmduVzl0L2FTckU4M1djK2ZPNG1ZT2FhcURROUhNREl3aVZZQVBMZEdu?=
 =?utf-8?B?STBBcngzMHFXditONkJTQkdpM1lrL0xzMm9PeVN1angrSmErOFhXZm51NnNF?=
 =?utf-8?B?T3lSV3I1djA3MmV5cTVEcytHVU5VZ1FmUDhlUFcyR2svM0xCSzh1K3BDVTUy?=
 =?utf-8?B?cWV2cmNjWEVyRmZ6NVAwc3Q4bFNQMmRKQ0ZxaUJaVmNja2tvd0ZyOUZtZTIr?=
 =?utf-8?B?Z2M2ajhwOU5vVkM4bDlZcXVsZ09BMVJ5R05CaDBIbWJRTUxJZ1Flai9JSDZH?=
 =?utf-8?B?UFZXQ0hNZTQ0dmJYY0xveDZlVWhsUG4vYTdabnNpV3AzT2RqRkQzQkV6QXlW?=
 =?utf-8?B?RlgwZnM3M2J2UEU0ZUQ5TUF6eFBtSWl2a1BXTG5LdVk4YTFqRXROUHJuNzJ3?=
 =?utf-8?B?eVVaWUtUM051SklIK3QzM3FVdHNwRmVJbG8zaGt2aGtJQWhQMnJ6OEZhd1pI?=
 =?utf-8?B?a0JpZVJ1dVR2a0JPODhhcFc5STBTZGMyRVFkTGJlaGZnMHdDbW43M0M5T01U?=
 =?utf-8?B?aTZtMEcwbjN0MkQzYWxoZDFmSFd1N1RTZTNYUDExaUtrWFVwbHZ0T3NTSDly?=
 =?utf-8?B?bVhyeG51VkJWTk1XS2JEenRpVWUyOU9EVmpWVXlTZDVzOVJZQ1RyUDRnb00r?=
 =?utf-8?B?M3RMWXphOXZvQ1dySU1sa2hmU1UzTVNWdW5IczZqMVFoSmZ5MkoyTXZ0U0sy?=
 =?utf-8?B?R2YrWlloTmZNMndWRTlWazVRL0RiZVc1ZlFPcHZFYjg4dVV2NkovY29zWURZ?=
 =?utf-8?B?SlFYOGE3S2kxM1piTWJleUVXMkV5YUhhOWRCbFNXNy9qS0E5NXFHZHJPcUlh?=
 =?utf-8?B?YXN4T0I3TWlmU3RiMlcwdGhYZEtXTSsxMVMxdkpKOEszcnBaUnordzRjRVhr?=
 =?utf-8?B?UWFYR3VYRWtZVHBoRXY1OG5maTRlTjhsZ1lOUnlpTDRSaHg1NTR0UUQzSEI0?=
 =?utf-8?B?d202WFBmaFplSURXNE8xTDV0aCtwSzJqYVRveVpPSHE2cm5lbThYZWVXRGtn?=
 =?utf-8?B?aEF3N0NRK015aWNETG5pMkFjZktBZ2JmUFZmVUpzRnlCYUljOUJRVWY3cjNy?=
 =?utf-8?B?TG1mVjlpVis0TXZHTWhMMmk5Y0xENjNuR0h2ZG40cGpyWFY3QmtweHdiYVZI?=
 =?utf-8?B?WE1VbkljQXlNYUpYbndoZnV5TGZWQVZiQ1FPcXJOM3ZHVmZlejE0ZkpHdlE3?=
 =?utf-8?B?VVlqWUU2TUFOcXVTMUw0cTQ4WTZzL09MeEMyWUlDVHdldUgxWWJ4eGxOZUZI?=
 =?utf-8?B?NHAydHZsMWl1Y2tEQ24zcDl5OEx1NVgrdlM4V1dyOHgxSE9MandIaXNkSnp1?=
 =?utf-8?B?dnp4NUxnMmtFMkNrRkJJbDZtZE9YNjVEK0haKzE2bEdFaWdsMFpCTFkyc0pv?=
 =?utf-8?B?Q0JtVDcyQk83T2thRjRNN1lpbjRIMnl6b3pyRjNGWlZ1V3RMbzRXbVVhLzI1?=
 =?utf-8?B?N2g2R1BsQXV4L2ZxMklienhBTmY1dk1PSVkraG5LSFY1bUVOTVVTNm1tV3pk?=
 =?utf-8?B?WDJwTFdDSC9SSVpBL3BpMHFMYjA4cDJiWDRtQ3djbVNOdytqMkV6NGVhRnQ1?=
 =?utf-8?B?WUVocFJVaExuZy9ncFUwdnVFelVBVjcwV3RCak40b20xaDB3VE9DMHhnaW5h?=
 =?utf-8?B?ODNHa3N0QmZpRC80Wm1Ic1RuTWlTZ1F4UGk3SGphbUgwNTYyZDZJRS80d25N?=
 =?utf-8?B?Zzc1L0NTZG5hRVB3QmVlaUkvTjY0UTQxS2VnRi9MS3NWN0g3MXhYMkJOZ2w0?=
 =?utf-8?B?bXM0VG5aWEExOURUTmh2N0wrUXNTRStDeGdNWElaWFl5cE9HbHZ0VThPRWEw?=
 =?utf-8?B?YkU2U05WeTBkQURiMmlYZ3ZUVjg4ZmpBNndycndXaXpYblZXSVQ3dVBlRVFD?=
 =?utf-8?B?TWhZY1drbU1aV0JXV0ZENmNkK1NydGZYbVB4b09kSHI5TUV2RHo1U1pkNkIv?=
 =?utf-8?B?eEJIYjJkSS9wVlVEbkhPRlJTNUovY21kSVpUYzRvbWZYNjRYMTdCTmt2S3hJ?=
 =?utf-8?Q?75HUZsFZSwATtGh0=3D?=
X-Exchange-RoutingPolicyChecked:
	QwnZBvWHe/euZEJuP99vF1dBZlX7S0mHBOD7Nq6fpRa/owwVVf0KlgLhycRHnUncjGQEOsSVk0kv4HhA3lnV7bGn1RiIyqdxJ14oucotrgzNqrxoJFcY1IbsQv+LkTv1phdyH5uCgYvrnoOmVFlotK2h5CxrlA2Q52MZmqSzVZKLdlknPn+cnzYuP4U3qanGKJcuU17Nii8WwJZjQqfC/rSuecskXa5Vx0BgW11zUB9AsKXKPT8b9hJfZcb3QiB5z7muO9BSCvdfoCIFW8oDhofm3LbdTvs6Af1rOAMZUO4cj9Sde59UP26ccMSj1FZHZ9T9aX2G/aq8a7UvfJhH0Q==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Sk4EhHXaaJkQOaGLiBibp/oPYIbWDF87cEIMGGI18UdpHyppS9wQ/7G75P+1Tq3VsPL9j05oFKx3vxVGJ2ku17LaUIpgOE0jBt5I4bABzl+U3CNsG41u2WIiORXxXsGusntNlgU3bH1vbB8//ayPOx0g+62gYs7uK4evrSwwiC8QYVUuhL3uaUi/g1w6GkrDsvx0ZeWLmcWL2qOQ/KpYQKdifx7qxfdnxGDVQDs/H9bIWn3xPZRFl8ZZHkg8AHnVemjfXZc6I729gy8ddw4lWUgH0ROKMhjqOEq3kUo3emW/6TRLFd8b7fJ6NGfd+7pTyXxP3mFyAfr/qMekD+2gtPf5mO813lHOJQnvUYxVqcYb/9lKik38A/4DV12O3TOc59ieS411bipnfn/F23iCtboLmzGrEiWK2w3EtJuzznJlLFwY4PhMntgyjD2+m1hMYBz+F11KpAzzqT72+azX2wssYwV9pOx+E+mGINp7Z3LRoA5TJFLxAq+QYerqeYhDGR/T4PftRgpnEznRT5dTiP8uBienmEB1kZSLe/ch1iaLe7EDtXDSyJ/Qgi7WfmjoKeZGOuSZB9R/9/EH+jKvNvC0r4VDnlGDD2HszBWGvp5MkXAYLR/z3VJYXYItp7++
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e2307ed-07c6-45c2-37c6-08df50533020
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:03:59.0847
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dMpFwCVN2lK1g9inBt6kgLu6a5gHD99yJK7calF4DBW9Uzier7WlpJZbGgA7583Wy1qnco/45BknKaZHvzSTjXItQOFi8lNUnYLyN+Is/NA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR04MB10255

Added to for-next, thanks.
