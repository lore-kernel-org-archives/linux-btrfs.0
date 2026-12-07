Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796606974;
	b=HTqgbozexHymYjeSwlSgKN8zHv2g4G6bUUJH+Vcp66qzfE07v7Q1NqScNxWwSdtOpKBn
	 sw/o4c0YhbzVG2eUEF3h883m9yPqUkJ/zD3BYqhoit+5dB2n3wyopIeqrYVtheietBaMR
	 F8BEW/fBVlKMhzj1BBqxX8qw+RCo/TuoT5ye2jhiGFEONxqwXqbQdcrnJgO/hGa9/2pX+
	 VvMhZy0Q42mr8WSJtQ+lNj73B2HqxM4XDbbxh0DCKOBYh41yO1lGBi4gDarzphJY7P4aR
	 LI5U7IOKq31Qbus73Sc6CELY7whl3cedCEuzR4ECOet1NHR7ywMfOi8jglKj3LMrjHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606974;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:
	 From:To:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:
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
	bh=YtYnef59taAjya5BECD7po//mvE45bpLLdS7qUaI7A8=;
	b=an0vzT0s+BZ7sLQFUg3GFx+//x/oqh2nxCLdjlH759IPFaB4l2liqz0d3ofdFhLWZHJQ
	 iDnP+9sZXWjmC3TNT/UuLHeEBRGu+yiCDcJkd4zRx0fe4rTbv1kSA9ZOzMbtdQjJaxu41
	 LPGyJzcOJMm6lHRQZB7NBRX0lLIMDrTcrBU0AjGEgtyOxf0qoNWztv2s3yWLuRMc5a0Dy
	 qJ3RBh+gz2oelnOyJjKHdLcsNaD7V6w2vcLqL3Fn5a0Ub6ePLgJFVIz8Grb0VVgdZB4Jl
	 TQF9mY/ohq4Il0eIVvzKk2AsIH34kEhONSWn+9XtC+u2QvMhiBVtCZCA0jxPtApjKRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Xf3vnXts;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=GZzqmhfw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=216.71.153.144
Received: from esa5.hgst.iphmx.com (esa5.hgst.iphmx.com [216.71.153.144])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D46C606A31F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 01:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D46C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=Xf3vnXts;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=GZzqmhfw
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796606982; x=1828142982;
  h=content-transfer-encoding:date:message-id:subject:cc:
   from:to:references:in-reply-to:mime-version;
  bh=IcepGsm7/Xly7+Yv5TQaeLZx4pDjzuyoFNnOH6FTdHY=;
  b=Xf3vnXtsEiV4VHA+849Ryw3Cb0/Rh3rWPX2rW6ba/CR2CqUz/KFYRC7t
   /OcHN7F+ksUZauqwv7CmW1nZx3sgu9177MaKsPOpj9ZhmxlDuG4UTKkDA
   Wac1VuATgc3snwTkhT873/DsIg7e6hofxyTgUgZQPr7cFFBZk8NRxVUSv
   MFX0t5wvUnomtzwvdGPWW3Ig+4z3FZPu77PClvLq7PNVDtxKvNykdaDql
   FlX9I9UEh1Bk7szXhXmVgdGINlDfJVswnEOk0Rf+X9UJrP90qyB+OFYka
   OxHc3qjVPfytWGG0L2bgs8BnMgGIOZo8dXdhT6v1joyLfEQvEDvguAWVw
   Q==;
X-CSE-ConnectionGUID: 5CUTIj9BS5WEjk/y+aDFSw==
X-CSE-MsgGUID: vTampNU3TyOc+/NnunJgXw==
X-IronPort-AV: E=Sophos;i="6.29,82,1794844800"; 
   d="scan'208";a="161655857"
Received: from mail-westus3azon11012054.outbound.protection.outlook.com (HELO PH8PR06CU001.outbound.protection.outlook.com) ([40.107.209.54])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 09:29:35 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ld7RE9kElDI67NQeEKxKlfNeG4XF69aA4fIbXbJ1JGAnoMKiGSFqH8zBIlUPNN3ivER2Gams07sD5w8NgPhyHH8b9QLDbGbJhbfIhum9GsY/BOC9HTTqi1G92BVDHGMODuGQ7juYKBuJoD579eGGcWarKLW5o5GQNv9ixqRizlKl+6Mhv5gPVKKQHFjDtPEn+CUW4I9Tx3ua4GNqFRyvirsqDdsoBm5Ifrj1kYQ4xBIlN/BtrJCAcnToLC9vOwtYBvsjvwBQiUFaS+5C+sQZrUxlJ93RbxmeMzTXS5VeNYf0SqMZm8GeC1TS2om05bCIghP4DCWh+eGWY/A1Cdri2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YtYnef59taAjya5BECD7po//mvE45bpLLdS7qUaI7A8=;
 b=MPZK4C/IAtp6EABehGUnX/GGl/MRJ2Tl00kTPyjcXSYzsKmutbe6z4Avxm4vFlJ8sn+fE9nyiCiB/AKSh2om31pQHKk1j70b5dcsmyp03WKisc/pegJd0ZrJUBPPbLOYeLsebo9jR1CCJJAlXVG8nxnFNt/VsTDdhchzrm6av4aQQvkHCX7VUyU9xQEnBNt7YASqul3i5ZbuPhRyrPN8qjuAH4qD4XcKcbugoTthtxK2TeDLH1832REFkvY4qASc4kOAdVHjnDB0HdACvfTNRMEknciLYnjIXrWy1oID/InYEulCwZDkh3vwh3LQZZk4s/BkNWk7z2gsVKoZGNbiYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YtYnef59taAjya5BECD7po//mvE45bpLLdS7qUaI7A8=;
 b=GZzqmhfw8h9oSuzqC9J6bZwaal9kUV/cMqiHRLvh9v3bOEoOMM4WBuymMKHhQ2Jr1vms84YnkPeJ51ms7VLj5RF81foKoIkAaEB1eg3GIlAntrIqdgUJwx3khV4HbJC3SdvOwWuFLxrIZ7WelJwtTTXvbNbFb5enGouC88VFW5I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from LV3PR04MB9258.namprd04.prod.outlook.com (2603:10b6:408:26a::17)
 by CO6PR04MB7475.namprd04.prod.outlook.com (2603:10b6:303:b0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:29:24 +0000
Received: from LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2]) by LV3PR04MB9258.namprd04.prod.outlook.com
 ([fe80::1d27:4d42:3be8:77f2%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:29:24 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 10:29:19 +0900
Message-Id: <DNE40J61JDS7.37968TFKTCHLZ@wdc.com>
Subject: Re: [PATCH v8 02/27] btrfs: zoned: reject dev-replace onto a target
 with different zone types
Cc: "Damien Le Moal" <dlemoal@kernel.org>, "Naohiro Aota"
 <naohiro.aota@wdc.com>, "Boris Burkov" <boris@bur.io>, "Filipe Manana"
 <fdmanana@suse.com>, "David Sterba" <dsterba@suse.com>, "Josef Bacik"
 <josef@toxicpanda.com>
From: "Naohiro Aota" <Naohiro.Aota@wdc.com>
To: "Johannes Thumshirn" <johannes.thumshirn@wdc.com>,
 <linux-btrfs@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261125102956.266389-1-johannes.thumshirn@wdc.com>
 <20261125102956.266389-3-johannes.thumshirn@wdc.com>
In-Reply-To: <20261125102956.266389-3-johannes.thumshirn@wdc.com>
X-ClientProxiedBy: TY4PR01CA0092.jpnprd01.prod.outlook.com
 (2603:1096:405:37d::17) To LV3PR04MB9258.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV3PR04MB9258:EE_|CO6PR04MB7475:EE_
X-MS-Office365-Filtering-Correlation-Id: db1bed2c-5a60-41e7-8121-08df540186d8
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|19092799006|376014|366016|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	5MrufGpxLhsrN3SYERJtda/hM4F5v6A9aWMzTBdzmBob/+5u6Or4k75JTzF3ylooQIXRIYkpibQkeGb1mN2bV7I1FDr7OFvmsB1FVdJLaQ8RyByN4oPqft9QeU5+Qly9OM33l5RS6CAz4Ks88F2/0HjYx6XExFAlheVDlxH9qmpGCXAjhrBwfgGpAwF/5yAXKhngAK3D2/2lJoZLlIAmBwiFBQcjq/CqgZH+ysZPDuS1ZTM+xpib/zYpow+ZJMGlNKPjAPUw+iP5klMpwVfMoJ3QWjSsD+gCMRzgGShkis9hODQ9TNRum5165lS1B7r+86xW7NUKElILSa8nyAkWPjX1/QVrY9tDsFo0U7mSz6wOG5DLYJaYPwvTCyp7Z5k1nxxVo9mLP4b7q0IgFkKPfAHK8hwFj+7LYYaJ/rr8XPgHrkNYBDFxw/N4j/xY9ORzLZV5B5xtEYlBDUpFuiFNQtyoOqnBZ1Y4+EBUvagq3p4bvcwRF9Lruwkpei6C6coTgrT9UQCIvRYKRl8hjxcAbFrFIF8yt3iZH0zyZRc253Dk1ROmOD8/bLqQKBcnoUHM33GcfcVQzTqskdJSQXutZDNqebDC056q+7Ka+fiFn9Su5pVATygPh6z2aXU2pcNMmzbq6I7P0+6ctuM+ZUuQoC0OayPTYVLpEvIoYdFaQos=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR04MB9258.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(19092799006)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bm5JRmg5VTRVVDloWWM0MlNQTVREMzBNS3JLdWhUMHJmdmhhd2Q1c2FzSm5M?=
 =?utf-8?B?YllibzFXdnVxUTgwYjZ0YjlOTjdIa2E5bTBhTVZsZmc3czJmVEZXUFVQaVJZ?=
 =?utf-8?B?enB5U1VCNG9TQlpUMHFXMi94N3M1WUkyci9GMGdTNlpoSERDdWozYnZBcE5q?=
 =?utf-8?B?OG9RUFBIUlhpV3pNY2RuaE1ueFBmcVVGL3RSaEFOY2ozK2c0aGQyVzdxV3Iw?=
 =?utf-8?B?ZUJ0Z1NFS0xZQzFhcnIwMWRmM2JFMXNBeHFQY1ZIUnY0WnRNTlQ5ZFVKeEhH?=
 =?utf-8?B?VG5FTVk1ODlnV3hRS3F4Qy9xbTl4d3d5YUI2WkZzUDE0OURuRWl6UGlyYlFM?=
 =?utf-8?B?V2pCT1hNN0MvTmR6TURoZ3U5bHczU09WUXBKdW5oVE1nLzVoYSsvVEkzaVN1?=
 =?utf-8?B?bnJtT3hOZW9wOXZveWZWY0RJSU5mSVU2RVZNa3FGenBQRDhkbkVLSUFHdXdk?=
 =?utf-8?B?NFhPRVRxRXBpYlVTOU5VTnJ3WkNldUgreDNXa2ppMmN2eTJiZmZrdTFUZ2VY?=
 =?utf-8?B?VVVSYjhGNzdjVU5WLzZFZytHcVVlUytKdTRESkUrYkp2U3JCS0Y3MEV5bFdP?=
 =?utf-8?B?WWhIWmhtUXh3bnA3cUY2c1dwMHAvZnpsbk1pUzNUeExOb2ZUQmRId1BmUWVM?=
 =?utf-8?B?WHljQjNicDl0bDhSUEt2ME9ibHMyVnJ3MHd3ZVpNNnY1bFdIay95NVB0cG5E?=
 =?utf-8?B?djBRMWhYSll1ZHR2S204VEQ3MlpXZUg2NjZQL1VNTk9CQXVZTWsxbzFlNmZz?=
 =?utf-8?B?MlZSdDB1SDJLOEZpZzRiYmpNNFdTeEgyWWt6SGJKL0VnWU1lalNpT0pyR2t5?=
 =?utf-8?B?RW9yaW1MT094OHMzakZBQng4SEViR2tUMEVxR2tSS1BOelQyMGg5SDFSSUNk?=
 =?utf-8?B?V0lHTW0zTjJzdG4veENVakNwWVZ3cVlJZDhCa1Y4a21RZjZoMEx5MDRvTU5Y?=
 =?utf-8?B?MVdSeWUvU3d4MC9jWHZoQ3NQZU5pNjkwZHlsYUJkMy9ZcWZ0WWVyTGFUak5i?=
 =?utf-8?B?UDVYRFRYOFRpMWd4MHBTT1JKb1BkVmZrYjNTRHY1R1NwNUtIR2tmSnJhdkdD?=
 =?utf-8?B?dDNuVjZiS1pSVW92TXNWRkY4SklaNHl6UnoyQ0dDbTI2bzRxTk5mWVhaUmJ0?=
 =?utf-8?B?TUlvUkNsR1gyeDZyZzVwbGVwczFzRkhXVVJ3RUk5cmlsR3V4czBLUHBhVDdx?=
 =?utf-8?B?dVVZbzlxS1hXOTJUWHBBRHhBRHlvZ3UrMDcrdjhiVWtaejFGWE9WajlMSkNj?=
 =?utf-8?B?c3ZtWXFMMU83NXFiUlJlUWZYSmF5MFZDbld1OHlMSDEvL2ZkTjhvUmt5QnBw?=
 =?utf-8?B?NEFwK1Bpd1RGY1hjcjV3NFN4dTVTaHVWUVhUZXpaRTEyQW9kakpvVWNLTWYy?=
 =?utf-8?B?ZUpjNGJTQ3hPN0Fwd0NibWxHSmEza0Z0ci9DQmI2TWNLODRjUTlLM1NLbTBD?=
 =?utf-8?B?MlV5T3lyTFVHU3IvamRRK0s1SFBSVEtST0FUK1ZpTkZVRytTdU9iTjdUZ2xa?=
 =?utf-8?B?SUgwSEw2blhMQk1naUVSWXd4TG5HNXROZWRha1ZaRllXT3FGRi9XQWZMV1Yy?=
 =?utf-8?B?bGFsKzcvd3lNTGM2RVpGakdHS3Z2d1NOZ2FqS3hJRStXbzRoLzNubEdHK1dt?=
 =?utf-8?B?Sm5jZmlWTC9GeXZna3YraHdVVG5SR0N4enhVZjNidDE0T3I5QTBOU1lpUUR6?=
 =?utf-8?B?c2J0TDB1eWZtb2dRYUlCTk1Eb0xwRXljZEpIdjFqZW9HV2V1RUp6N0EyOU1O?=
 =?utf-8?B?bXlZblJLdkVjdDloSWZ0MTB2eGZrL2NmUUY5eVdwL1VSdm1kNUQ1dE4wUTFJ?=
 =?utf-8?B?NmVsNTg5OU1lcXV4MmgwT0lWcW43SFUySk5uMk1JUDVyazhiL0FkWmlyYWZR?=
 =?utf-8?B?Nmw3TVUxR1FhUUl1eCtkOENUQzU4R3NNVXZqNVRLQ3BRL2txYVNzMEl0YnJF?=
 =?utf-8?B?clpoMEgzU2loY0RtTmEyd2x3WnppU2pBMk5ISXNCV2pmUnl4ZHpSWllTcTlj?=
 =?utf-8?B?b21sd3FOUUtnQ3RjemF0bVZVSXIvbmNjSkJpaEdXdEJRTVBaNGIvaGdrWENm?=
 =?utf-8?B?NGNUeVpwYzIxeE9PQVo4by9pdEpUL29FcnNKa2ZxaEFjSERHc25UbzZaU2Rk?=
 =?utf-8?B?TWJDMXMxOVlaQmUveUZ4Tjl0Z2FScUFxZnN0eDUraUE2cWY3KzRZTWNTbnpu?=
 =?utf-8?B?d01ibVArdmdXblBxNDdLNU5pcXUraHR2SEdYdFplSjlCa3EraTNabEZZTFFl?=
 =?utf-8?B?a3J4ZHNhK1dVZVJwQ3k0UnZleTJudStFNU50WDZVckRmYzd0V1l5bjJZMFJK?=
 =?utf-8?B?TE9IZmlpU2xTUStVNUN3SlVTTVlldjRvYXU5MnpUd2tlRm84UnJ5UnlHS2FG?=
 =?utf-8?Q?eGUI11+ELcAVKerjDgEwMw/CXMTLDb1rYDs3+dn3an2ry?=
X-MS-Exchange-AntiSpam-MessageData-1: PlbopMxS+fSjEQ==
X-Exchange-RoutingPolicyChecked:
	YwcsxDIA0tcCFmgnYVHo+dMTCABzihDDrHbj4oJ08JtRsv9+6dkGjaMWRfUOAAVV+YxQuuEMrFm23Eb8QFxdbZPeTNEGakzHYtkXlrmMNRZxblJi30kN5QShQ7UullvGkhkHjimMqtTH/I7tqBikycENcDlBfTyfxhHj2BG1Q5/9u3eFnZSvN5NFYsUjfIjiW6BQfTx+8sYwbYqX+djhvyMn9EzbYt19k05jw0a/BM1OiKNP3wFjpyh5Sogj99tiqnwUlRt/ihqtl53goW/5/vdusLi4oXmvAnqxdWMYaC4rle9jk2hZmTu7nvYuADNR1vF4bL6sxVJvs9Pq4PKSeg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Q9xGi7ZaoONOUCS14JrFVRVDs7SoU63qOJACs7QiE+YH+mdTzKgn7OlKJDGdZSKAzU1ZhdwJ8HHmgToT1mUHH3oqOarWQVwPi0L3wqZCXGZPcoQAp/n57E8szV3LrBqfr+fggiR97ViQFLy2H6U2bbDJyNeTv40aZ1jEba4MGObiT7Nar2xNKRHdwhnmfT/6HRMGUK3EVXcrlD7bC+fBaqk9XUt2gBN/hV9tSgcbDbm5pATuhrXgXo9M46lIiqKsq4Sj+6RQ4N94dLXo5VHJcu+bfZQ17teVOceOAmugQI+cYoOZK/ykM59XT+dTJ4EOSJWBJPhByKMYCpHqDQvcx6CJpSF3TlhWBxAWkOPVYxaaKkEa51dC21GMH5hjFPZDhlobqqN8Cjbv/rjcawjS0hTN/k6Ua5QyCYW9L3BFkY2fnM/rz5PHev6vNNr01TrWv0pvnhoGRLtSqA6cl9vCHElPpOGKyYKBGZIMGPMV7b1oyd9CGQWAuDDqtORVm0nL/PycqF4H6Jb2dI1NIp7o6G7qaAux9q4MPhumjsIvBTqGHJYh6Nbs2aOi8VX0TGct+yPyNlYpTGvCGKqDqfb0+Pg9zd8XOmJ5gLDCg1DU27FCcS4l27lTdBAqmUg+QsJI
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: db1bed2c-5a60-41e7-8121-08df540186d8
X-MS-Exchange-CrossTenant-AuthSource: LV3PR04MB9258.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:29:24.5317
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZXaS1I5UWEAjrXqzP3Lp1WvIslIE7j5Dl9SYvePeOqijOBhJ1dyYpTUqNRv66ikmgrwWw8uUH8C6hhXFZ24OeA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO6PR04MB7475

On Wed Nov 25, 2026 at 7:29 PM JST, Johannes Thumshirn wrote:
> BLOCK_GROUP_FLAG_SEQUENTIAL_ZONE is set when a block-group is loaded and
> never updated. Replacing a device whose chunks live on conventional zones
> with one that has sequential zones at the same offsets, or vice versa,
> leaves the flag stale. The block-group then keeps being written in place
> on sequential zones, or written with zone append on conventional ones.
>
> Reject the replace if the conventional/sequential layout of the target
> device doesn't match the source device. Missing source devices have no
> zone information and can't be checked.
>
> Fixes: 7db1c5d14dcd ("btrfs: zoned: support dev-replace in zoned filesyst=
ems")
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> ---
>  fs/btrfs/dev-replace.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
>
> diff --git a/fs/btrfs/dev-replace.c b/fs/btrfs/dev-replace.c
> index 6f04d0a49d86..048780dd4002 100644
> --- a/fs/btrfs/dev-replace.c
> +++ b/fs/btrfs/dev-replace.c
> @@ -318,6 +318,26 @@ static int btrfs_init_dev_replace_tgtdev(struct btrf=
s_fs_info *fs_info,
>  	if (ret)
>  		goto error;
> =20
> +	if (srcdev->zone_info) {
> +		struct btrfs_zoned_device_info *src_zinfo =3D srcdev->zone_info;
> +		u64 num_zones =3D srcdev->total_bytes >> src_zinfo->zone_size_shift;
> +
> +		if (device->zone_info->nr_zones < num_zones) {
> +			btrfs_err(fs_info,
> +				  "dev-replace: target device has too few zones");
> +			ret =3D -EINVAL;
> +			goto error;
> +		}

Nit: This is still safe, but as we ensure that the zone_size is the same in
btrfs_check_device_zone_type() and that the target device size is larger
than the source device, we can ASSERT(nr_zones >=3D num_zones).

> +
> +		if (!bitmap_equal(src_zinfo->seq_zones,
> +				  device->zone_info->seq_zones, num_zones)) {
> +			btrfs_err(fs_info,
> +				  "dev-replace: zone types of target device mismatch with source dev=
ice");
> +			ret =3D -EINVAL;
> +			goto error;
> +		}

We would also check zone_capacity here?

> +	}
> +
>  	mutex_lock(&fs_devices->device_list_mutex);
>  	list_add_rcu(&device->dev_list, &fs_devices->devices);
>  	fs_devices->num_devices++;

