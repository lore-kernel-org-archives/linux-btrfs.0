Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796814240;
	b=QyyBx4sGVht1SfTrioibbEKD9RU1ywqGuyh0P7gW8eA3ZHj6J8ku1tctzv7lAAHsl9oX
	 idXhx38cUzAK/2/bRhXbV66Xt/j2PhlTSeQdJRv59ovQa8fQEZE9XETl/pSC+u+13umwq
	 +o1cbAXYxoJDqS0z8kA7Qc4f72GjloNsS9CACTHJspr5RKwBqhXvfzp0bQUIgTL4iW/37
	 /L/jDRXOzI72Nkxc3NqB3gZCNvMvTWqL6QwmHzvNx8u5JxmO51GURO0Fl1AbuiGdXJi7N
	 yxn9BpF+KIUu4j7zmwNQb5K114p25wKOYo3IjfAoezX+iY1Chew35fBc5LZouWjMtgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814240;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:WDCIPOUTBOUND:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=JBx+BKoAyp7biW64CH9oudFPpj+0cEvYGpLS+BWJzlo=;
	b=KbJMEH7zMX/KbDY44/Wr5OKBPOepCtDzYMFg0UsO9PADcGOYunl2g59T1sC6wc3oTej7
	 U9lzYg5RgCrxaZpiS9WY0tM96xLv1mJDjNKnJ4A7tZbXP9w70UMxP89Cf9WiiHRRorIR+
	 J/GTfkaaEpeG0M0SnhGZCuqaEL4tbhL8/U/rQ0M2Hv/q+JOc/q26xY3ImJ6wMfI8UJb39
	 wt2C5AVRwbxgK2/cvLhpW8Cpokw1vjv2Hn0MhPsuX+0aM1QOnXXG+NcxnqzElgcMWWzQs
	 uLkg2P98NJhTpKqPcyJjFDx3AR7t7qntFlSQkxP50yRKnf/m+5o6JqeLZgnDhAlO+IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XkKBwKuY;
	dkim=pass header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b="sCYtezb/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=68.232.141.245
Received: from esa1.hgst.iphmx.com (esa1.hgst.iphmx.com [68.232.141.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D03D606A31D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 11:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D03D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=XkKBwKuY;
	dkim=pass (1024-bit key, unprotected) header.d=sharedspace.onmicrosoft.com header.i=@sharedspace.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-sharedspace-onmicrosoft-com header.b=sCYtezb/
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796814239; x=1828350239;
  h=from:to:cc:subject:date:message-id:
   content-transfer-encoding:mime-version;
  bh=WlHa63E38BnId2qSJN3xw85xu2gGI7dKgIeszVkFAss=;
  b=XkKBwKuYrGAprFqmLyb/EN3crB0w6XGUxkditJ5sek3yWxQH7UxL4zjx
   ga/S4jQyqsy4xxRZYLyByTIXeuTSrr4SClkB4cuOWAqrg2J6dbS8uts5U
   UJKhDDZNlXmJcs/VZcPHT7bwxG3lWzCUjLJDZiVSpg70WxDbyUh0htTKy
   8xCkO75maKw49isXwpiYjNytkrbXBBrxXeuL2lXlUIGvu8KE0+eksHaiw
   dyDGoMRVwkbC46AqSUksGLPOavYTfRaZmXsCPfm2st8VfZyYWa7an2j0w
   m6zJlUe86ckjZRJnH2WL+/DFMIMVHjMoA8D4uP/G87ngI+svpYAuZTZBP
   A==;
X-CSE-ConnectionGUID: VuIex6JkSUKEpFh5GVzOzQ==
X-CSE-MsgGUID: xAjo+LtPTa2uNy3wskXZ9w==
X-IronPort-AV: E=Sophos;i="6.29,87,1794844800"; 
   d="scan'208";a="162843853"
Received: from mail-westus3azon11010061.outbound.protection.outlook.com (HELO PH7PR06CU001.outbound.protection.outlook.com) ([52.101.201.61])
  by ob1.hgst.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 09 Dec 2026 19:03:57 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AIKVIqz6wBR8umUioPk/mhvRK2t60n+WZHdr0EMoHdqn9Zy7YOuDLTvXaQ72lyYKhx8YCiptcffexJXpeOEyp2V1abTnR4NdXoKPhHqevaK7n9PjSrsjhX/p09kGASYqtkWjYszguFusvR5tMtr2OteRr8SKMPp0GsK/P6wXF04DaJY2H8OHfBLoGTGRaKopmCmbOxNCuThkCpQz4d6Ctj1qIdpBMktZ5z7dQrdwR67Bos4CTZnMbJqY22C3aCZt7WiT+F50KmE8mOLC69lxcOHOdZyGFFm2M3sqFoPDkMixh9gRAmbPBsmf+up1vgzTVY/aD+qbu63ZDWwPuHofGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JBx+BKoAyp7biW64CH9oudFPpj+0cEvYGpLS+BWJzlo=;
 b=iN+LPO6laoe0cWU4QobR2m0ftlLf7iflxFpWsdUfPhAThOpQc4SL+j8VLAp1AlATNJvTQUSW1t0ztneeLv8O6s+sKtAh3Px5WK6ZAPdxtW5yw/kZLrVSZgw7kisxToNpzMIGjNMMyUrcGVmiKuQCPDA1NJaynbPyXYSn7njz+8JOMtt92xxFM9o1kUAzu5z1ypwACURJLsuOjQcKjbT8UCarRSbZRgNtIIdfWlnwagZRzdDNG7cqZx1FY+3+YWaM+DsnOTQSGZ17oAeLq8vFX8cgIN6nWigtHBfD0ng76C7tIXaZRd+T+1YxoR92cUq5Yt0cp3SiHGeVqfwigiwRgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=wdc.com; dmarc=pass action=none header.from=wdc.com; dkim=pass
 header.d=wdc.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sharedspace.onmicrosoft.com; s=selector2-sharedspace-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JBx+BKoAyp7biW64CH9oudFPpj+0cEvYGpLS+BWJzlo=;
 b=sCYtezb/t50qhqJ7QX8f189lzp521Z3hT8kagVF80LFhs7KIrr2PKEjnafPtQNay+LNRWDq70hM18/EmFEvXqIFU/IDOl2f5S1f71KN3GnScRBgk0y7e7i3SUrlwETRGI7Cy6acvFdWzG/CxP1NT0EZlhuvXkDcqSjzzg3TffIU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=wdc.com;
Received: from SA6PR04MB9447.namprd04.prod.outlook.com (2603:10b6:806:436::21)
 by DSVPR04MB423746.namprd04.prod.outlook.com (2603:10b6:8:37a::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:03:56 +0000
Received: from SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825]) by SA6PR04MB9447.namprd04.prod.outlook.com
 ([fe80::14c6:1c14:485f:1825%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 11:03:56 +0000
From: Johannes Thumshirn <johannes.thumshirn@wdc.com>
To: linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>
Subject: [PATCH v2] btrfs: fix circular dependency between cleaner and delayed iputs
Date: Wed,  9 Dec 2026 12:03:27 +0100
Message-ID: <20261209110327.3146082-1-johannes.thumshirn@wdc.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0165.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::7) To SA6PR04MB9447.namprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA6PR04MB9447:EE_|DSVPR04MB423746:EE_
X-MS-Office365-Filtering-Correlation-Id: 68c0e8b0-e253-42c6-83aa-08df55e41e4c
X-LD-Processed: b61c8803-16f3-4c35-9b17-6f65f441df86,ExtAddr
WDCIPOUTBOUND: EOP-TRUE
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|19092799006|10070799003|18002099003|10067099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261026121527099003|261026140227099003|11063799006|5023799004|261028144727099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
 2AEadz6l3HbsKdTRcyWSzqg7Mlw9Qy9Qu/Kqr//Zn0tAJIqAmX/sXOJ1EsAB+ltzqObw+ud2XqXnUPfuEjgl+oxcgzbldz6k2moaNlaDr7EZWbH6osO3WpMlx1VEZfY7/C4xMl0OOVQVx41ttidpbSABee9WD1a/+ICkhDgn/2uXSx+c6iJXV9DkfnMUaxYvdWQXWTY5Y2F53aUcPDJmoJH+KHsVir65yGcr/elTvWx15hk9X7RwnxtS4N/sEdAEbW4MZ2tWNYLdHFnta7MBueIx8eMV6Nuu2VuBZYVyk2dNWCuBppuVhT8uAh3FEf2SrUOhi0ROKihT6kaf97+Itrkvyf5hFPma7bTd6/uu/uUrK1/RLKEBKBJFw75FAMzXs7hxQ32SZLnICSJa1mvjG3yEFLoUnXAjhUBbOHDW2L6BmnUUGL4FU4uC2IOmU1wwGCAzNUfUcXgjVdmWWm5eujH0uQ3DAWu2J0ekvnYI9Ao+CuF1Dq5c0a9lDMJIH/wMxso5fhv5LoPtcmxzUfqIVba8bdzU2+TUS+cWuip1K0osQ5uyhkon0KVpkzhPFL64lRKb441Az/hIT5C8va5jWvq185OwpZ58BZ2apd2EXUAy3vvx1vpQqa/A1aIBs5mOqtqYSKdaHmMeWqgXr44I/ytGG3pt5n3MWCA10kpJeFA=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA6PR04MB9447.namprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(19092799006)(10070799003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026140227099003)(11063799006)(5023799004)(261028144727099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?UvbfDFJlVaHEk4IlhiE+rxdYi4qEERbnMTFfIsFq0xKLsiTopBJG4guLWWpJ?=
 =?us-ascii?Q?q25zCHJcyac+WUZW67Eohu+rH/FNeA/K4K7DXIZkmq4D8kvdkXRR2KNU9o3I?=
 =?us-ascii?Q?5EpJKEz/Jht+TdTBMRPNQcvz06r7FQp4+yD0+OLygxruBzNUORuup8joH+Ew?=
 =?us-ascii?Q?0Q2kNrfznWremVcbYzl2uqNGsDGfdwZ/7287nMLpEfi+ikEis53nhXtENzqz?=
 =?us-ascii?Q?jgAkKgFMbuaM1+OREadb3rxoFl0jt5cy55+ca2x+2x9zUslNisTAvvdGxmjb?=
 =?us-ascii?Q?SdNV3/nU3+2P0uBgOc1HsrxysE1R1efpTW9k57SAnbEuw/Tha+GxQhLtZTuH?=
 =?us-ascii?Q?EF13R2A0ddd3OZVOXlo3D65a8uCYFv5dvYrk05sGTBuP1wSSTwMOdzlkoX1S?=
 =?us-ascii?Q?h6lSP+6Ukew6LDH40RJvndHpjVR1AHraAAogYbJakFQvBFBW6y6GlLoTxLwn?=
 =?us-ascii?Q?enEMTRpvYTAXjBdcGAcBqaBJaWnbzryDYl/Rob8wcIbZ2JeGcsTzppn1VKyL?=
 =?us-ascii?Q?B8F0Yz0mdxOX8XUbfL/+pk9c9l5S4GMagYeIlvr+bWhMcPe/oP26lCOBqIva?=
 =?us-ascii?Q?JUxCWDeYIUzN96TU13ZPpCu1XvshCIOkSdIRI3E/9zgSJCSc5aZu6drQFicV?=
 =?us-ascii?Q?IhhehnwsT1OyaFYHD35VaxWusdh7vhFVChUgdBzkvYSUQaRs52HVOmsyd2Id?=
 =?us-ascii?Q?bzwNsixr+04nA3q3+KeFiPLcpV9oVwn1swv3UdwmQusK1OfE6coxgcWIB8dX?=
 =?us-ascii?Q?lr7heQyuZBBR9OZ18ZURXV+joy18POqCYdEclJPfnl6Lg2aCsIG1Rv2NA/hg?=
 =?us-ascii?Q?aFYdRjCCVpJPSibRe59xlNhC4droSHeOzn+hCFpeRB6tIZWHehx9fw/iIS4H?=
 =?us-ascii?Q?/NuUdhafzOVeBpvnOO4CzPMJNMhoInzzxC8UIv2O6VPXxXvfjA7XauN7O/RR?=
 =?us-ascii?Q?234lt9rMvWc55AnJ+c0HVOUCIoPWqdhlz9ukoW9DzHHWx/lMgBVGgJ3+f/m5?=
 =?us-ascii?Q?ctmBvpTONmSqMc0mINKChIP+SVtOmOJNoo/JgZQLtgiA1YREZ3WZJlo0JL/X?=
 =?us-ascii?Q?X1DpcqAqbEEhJyOz/u/9/jP7gUAD3Kk3bwpJTg7QPfIExfiWJtV6ayKL1oWD?=
 =?us-ascii?Q?D7O66aol0gnCdhcGlvTooQ1xTUrZ1YEHGn2VQq10NyPb1ZtobcIOqN5mgqpm?=
 =?us-ascii?Q?msVvVxWijF+lTbFbyOKw+/gg4m9l0olGiSemPyn3wk+2zfcGdZXiFQBoxQ6j?=
 =?us-ascii?Q?O+TbzSw4zV8cRq3ici8bjGgaSSBaNDTaRin7jb+OGcbxzRDDWolgPlw7I8LQ?=
 =?us-ascii?Q?rLPKXVnKdBKOAO+HwtHvwyy5KWo3pvkelEtwoy3noZQOufh29j4yjVIpMwmD?=
 =?us-ascii?Q?a4QrrCyxHf60rb9XMkHv2K6pXW7ZhCd3fWTCdy+Phr1zGEt+6DOpMEujNVcy?=
 =?us-ascii?Q?/HzlrtZWCKbplqSORno2I1OV9D3y4A0SNja7kHeQJ2f55DLfCDSQNmelpzv9?=
 =?us-ascii?Q?pgTTIGGfPpH7+9ERsbKVHLS94+4qYd22on3NuTkfZV2rXeFDkz8cDOU4EHSU?=
 =?us-ascii?Q?svhHyOZyUarBKy0XnQuXRqgJFv5Gy7DbC0JZ5r/aZscuDlFu6oACHGkm2LY3?=
 =?us-ascii?Q?XmoZ5CA8m1KjDbfq88k6gJVAg4c7sM1cEFhI9FqJVgrEWEoqyT0kIi12qknS?=
 =?us-ascii?Q?GJpdDQ1/bI+I/RPe5D7Pxkfk5uAGnPxcrKXgGEJ/SwZnLYwmHR6shjgc3yCJ?=
 =?us-ascii?Q?zZ5GWGkqae92SivdT15fY+Mt6+48HCpHZgTpM6RPJzZ9VUQwprihx2Wj48to?=
X-MS-Exchange-AntiSpam-MessageData-1: F/9DtPY4sx1kG82pBiXo2GglV3ffgwZUCgk=
X-Exchange-RoutingPolicyChecked:
	nbHki2BbMcKLKMghb8OOU/7xQdHbKEiyccgnjyvN5TpNN8X3k0sk3MUUkQu2kkFj4bpmm+qe+UH+UuTxsbasRYU4+lxqMWOU0VE/z0DIMpNtxKyBc+8COe9VEweCpQT/aYzPwQFNTe0chnoFTE2AYcaSbSDDbzXgYkjhSboqPPNMr7z6/lyE0VlVL2LiUCt+4eNYrb3ytD9ZzQ9G9W4NM36uopOS248I8W3mEPetYEiFbVAFInWZNc1Lw7uoJM36ai9RB8JWn84eagWOty9m9Al6R/XPHLTST7TE4rQ/6mRsBX+yc+h3MOOxd2dB1M6lEGxM0bmPaiQcgiDOQ+BAbQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	tePf8JgCMCuulvi6LC+jRcmZ3I0kiyrHkHSbUd0onkQLHGOFV6plLh1Ei+YHTh3Am/ybMMeMYXpZY9ALQ0s4LPCHBMiKwEQkLBVyifr9OWmqHyYsNxIWe3iz4Izz66ftoZn0/nRkDbqeU+jrGBSjIm5lkHlXdt8mCWYK7HztsROfmO0I5Us8mkDPtZHt46WSGmUu8Vq7GsagOxWP0bK8ppviZt1qT79nFTcP3nTJ8EwU55ZuOqIYoEM3bko8JUCDWbXo2GxUOwhJ18tlHCyCQMK12OBtlvIXQRYQb/mojqUqA+VWrusp231yYNA+bPGSTJtlzLUsAA1PWtGdbvF7zbEuuAyEnH9CgSg18rUMSlNalCzKuoK+Jn7qZEmH2fZNKSPVcwAp6Qg74vDxdaegm8/9CwR8eCgtBc4TessqxbSxkEezRtSEV0JH9oNkFsL6PhtTAr7KOrKguMdszqdaiE0eOtwo2jNeXXVirIuDsFzUFlKOiqVzemZi22+4lYvva1k16nZ1frudMBj/BfVKN9feLYdm42hFiYV5LpnRm+Flnq4Tgzf1zVlN92zNLhtZjLn0KpOuGS1EPNHoOCIQvs8vBnAF7Qf6fjAJ4uGFbi8wOpTq0u7EXly2ovpFDhnY
X-OriginatorOrg: wdc.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68c0e8b0-e253-42c6-83aa-08df55e41e4c
X-MS-Exchange-CrossTenant-AuthSource: SA6PR04MB9447.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:03:56.1218
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b61c8803-16f3-4c35-9b17-6f65f441df86
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nZLBfzP2XhEvythVPZHhO0Vf9KfCv5PSXMymlRizjilcc8D72bq1yg8gmwLVRBMC9vJmszHtnChGou8rJLx6b0ZU8TZEpH5LU6AERG19dys=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR04MB423746

btrfs_wait_on_delayed_iputs() waits until nr_delayed_iputs drops to zero.
That includes delayed iputs queued after the caller ran
btrfs_run_delayed_iputs(), which are normally run by the cleaner.

When the async metadata reclaim worker waits there in the
RUN_DELAYED_IPUTS flush state while the cleaner waits for a metadata
ticket in btrfs_delete_unused_bgs(), neither can make progress: the ticket
can only be satisfied by the reclaim worker, and the newly queued iputs
can only be run by the cleaner. Unmount then hangs parking the cleaner.
Only umount is reported as hung, the reclaim worker and the cleaner sleep
in TASK_KILLABLE. Seen with fstests generic/751 on zoned:

  kworker/u80:10  btrfs_async_reclaim_metadata_space
    btrfs_wait_on_delayed_iputs+0x1b2/0x2c0
    flush_space+0x3e8/0x570
    do_async_reclaim_metadata_space+0x11b/0x310
  btrfs-cleaner
    handle_reserve_ticket+0x26b/0x710
    reserve_bytes+0x4ae/0xf70
    btrfs_reserve_metadata_bytes+0x22/0x370
    start_transaction+0x4f8/0x1580
    btrfs_delete_unused_bgs+0xa4e/0x2110
    cleaner_kthread+0x2f9/0x4a0
  umount
    kthread_park+0x105/0x180
    close_ctree+0x10c/0xaa0

Run delayed iputs queued while waiting in btrfs_wait_on_delayed_iputs()
itself, and only wait for the ones other tasks are already running.

Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a waitqueue")
Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
---

Changes to v1:
- Reworded Changelog
- Fixed Shinichiro's email address
- Fixed Fixes: line
- Don't use list_empty_careful() but use a helper taking
  delayed_iput_lock

 fs/btrfs/inode.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 9f75a0bef4e4..276671740108 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -3595,6 +3595,7 @@ void btrfs_add_delayed_iput(struct btrfs_inode *inode)
 	ASSERT(list_empty(&inode->delayed_iput));
 	list_add_tail(&inode->delayed_iput, &fs_info->delayed_iputs);
 	spin_unlock_irqrestore(&fs_info->delayed_iput_lock, flags);
+	cond_wake_up(&fs_info->delayed_iputs_wait);
 	if (!test_bit(BTRFS_FS_CLEANER_RUNNING, &fs_info->flags))
 		wake_up_process(fs_info->cleaner_kthread);
 }
@@ -3645,24 +3646,39 @@ void btrfs_run_delayed_iputs(struct btrfs_fs_info *fs_info)
 	spin_unlock_irq(&fs_info->delayed_iput_lock);
 }
 
+static bool delayed_iputs_done_or_queued(struct btrfs_fs_info *fs_info)
+{
+	bool ret;
+
+	spin_lock_irq(&fs_info->delayed_iput_lock);
+	ret = atomic_read(&fs_info->nr_delayed_iputs) == 0 ||
+		!list_empty(&fs_info->delayed_iputs);
+	spin_unlock_irq(&fs_info->delayed_iput_lock);
+
+	return ret;
+}
+
 /*
  * Wait for flushing all delayed iputs
  *
  * @fs_info:  the filesystem
  *
- * This will wait on any delayed iputs that are currently running with KILLABLE
- * set.  Once they are all done running we will return, unless we are killed in
- * which case we return EINTR. This helps in user operations like fallocate etc
- * that might get blocked on the iputs.
+ * This will wait on delayed iputs that are currently running with KILLABLE set.
+ * Delayed iputs queued in the meantime are run here, not left to the cleaner,
+ * which may itself wait for space reclaim done by the caller. Once all done
+ * return, unless we're killed. In this case return EINTR.
  *
  * Return EINTR if we were killed, 0 if nothing's pending
  */
 int btrfs_wait_on_delayed_iputs(struct btrfs_fs_info *fs_info)
 {
-	int ret = wait_event_killable(fs_info->delayed_iputs_wait,
-			atomic_read(&fs_info->nr_delayed_iputs) == 0);
-	if (ret)
-		return -EINTR;
+	while (atomic_read(&fs_info->nr_delayed_iputs)) {
+		btrfs_run_delayed_iputs(fs_info);
+		if (wait_event_killable(fs_info->delayed_iputs_wait,
+					delayed_iputs_done_or_queued(fs_info)))
+			return -EINTR;
+	}
+
 	return 0;
 }
 
-- 
2.56.1

