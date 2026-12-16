Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451439;
	b=aO8oJeFqN8rgSjteVp7hkDrmrLfY947Xq6k3R6qw3tPlKzCjQJUrBF+aCraBKuSzy15F
	 ARRzPrOXI05KI6mWdtU7LjRwGDqwAOttgSlUaO/mK6Ejuw+GspxmArHC+KmJpJwWQa0nN
	 QPDgWQvHjE4W0/S4po29UsNdKqYnxXNdkwZKZR0ztCF3UWJpk3c+KI2JClaKSSWcxewPl
	 vcOX9xrOAp8EFhZMMFNBX1SzUsq9NoyCemBwcmKclqnK4TAPRP7j5rkq/RpqvwKhlQV23
	 g1qzmjzIX8rHw2SvwnXL9hpMbs2Ls+a4mYbb7BoWomzdLtpbth8KcnLeC4R+IBjI+yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451439;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3WW9K2GUMoR7KUQiMsH7H3Mg8yLTkmoJp7Uoc/QNwhM=;
	b=rWrU7iHXNTWzLHhUlyxxRguKA3pQo4+/iUwWlqYn/Y0Y7GA2njOWp4JWedFSBorohYI3
	 U+2weVgNE7icpaKJ8F/KamMCAJt2X3CY1HiXXpIXAqRjvsYl4hYtTAmPi7/6BcDd/Ijye
	 nJGOxDLHBKwwFBGAYhIfm91hF5C668vchBq2qXH7k4HH3RaW50fR2mRMVld/tAR2KM4xA
	 JDoEwFJAvHorRTHJ0PTTVzA0b1Kbdv4ifD/Amfp66hhq6xpKX3AaznuPOJgeYRVC/Osi3
	 FKYAYgvv3tTjN7UnJ154dXb5xazIsCJKAMqe1GbN2x1UWkero4l6cKEDmAjOLOV06Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BSCt1+Q7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.44
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011044.outbound.protection.outlook.com [40.107.208.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B55560706BB;
	Wed, 16 Dec 2026 20:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B55560706BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BSCt1+Q7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WCzwYY27d8FRT55yYluDLDH74vRy/d1hW0Y5spD11C+ZNE6d12FJCrwjdkBku5GvgMtQclz/e1hBakgqtQARXdHC02IzYfRu7UmV+PJXQiGouzc8yfOiyg0olrMxwfc0dO6bRuMfPrb5Oq7715nID0j/YlseW6Ifxw4ILaPBZpi/E9DxScn5B3I88rrTZ+5oNDvSnoZcIoPjKHI9+9M/Ly0aCZ2JxARb5OGns7W717Yv2vnVAUpHl8D3GL9ePcwNPalVNxor2WGhQYTGZfhvgtZldUTak4xbNDuE/IXTt5SejMFOSjt5+iUrFlOYkmOqj74zZKXNx/sDK3kMshMl3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3WW9K2GUMoR7KUQiMsH7H3Mg8yLTkmoJp7Uoc/QNwhM=;
 b=bnWfr2bUHCwg+q8QErYmfT5RfG6nx8bJcz9VMCMiiKb/ZWatei9x7jQNoddLsMY2R8OLbiVAHpqQiEIybYcIZQKfgH0jy2o7MTTOCqCDi44j8+WKvgZxfKyb94SW3RZM0XgcUDq9nEvDfR77Gx2ecHoYftYTRR76yriLVXt5AAHbM6APOCJDQrpdExOkUh8mdZVUuPfP49TtRV8oKlSS6yn5G7GrfzcCvlpSncLzij/uZrUi7Hhrm58+PS0YWT7uh6l8OgUoOuB2DvyxTNODlNmDcp0XW6bpMWie04H3X0/SkgGJlC6lKE3PQ1OUOXd93/rExC9X3JuAF4hck07yUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3WW9K2GUMoR7KUQiMsH7H3Mg8yLTkmoJp7Uoc/QNwhM=;
 b=BSCt1+Q7FA/ZJWIuNzZd6L1iAx8/qey8GMxwuz6V5tJR4o/1GzNr/b7fEg+/yHl9WGHwmQgK95Rtb2De2v5OG7YRiN7IG2djJbHshJgQptgixffV0h0NqT8SXisqKaQ0Sq0ATJzn0qTvVTYZ/8moE9BCICg2k257p3/2MD33dsCs6MBvU+DWFwJJRTWCtETqhgoA1S4/5MiapTijiHVQ3WKnooBBn1tqlXEpDP9Fyg+3kmcHydR9krPTUX34wyzGy63h90oXh8Bhy784NYFqGrtyXDqSOhU1UeeHAsHjf0UIiAQ07NEG5mMq/c3WmZ3gN68ysu+r5VAG6JxoFCAhzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 DS7PR12MB5982.namprd12.prod.outlook.com (2603:10b6:8:7d::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Wed, 16 Dec 2026 20:03:49 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:49 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:15 -0500
Subject: [PATCH for 7.6 24/26] mm/rmap: make sure only rmappable and
 hugetlb folios can enter rmap code
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-24-ee31b3b253a3@nvidia.com>
References: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
In-Reply-To: <20261216-add_pg_folio-v1-0-ee31b3b253a3@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Michal Hocko <mhocko@suse.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, Muchun Song <muchun.song@linux.dev>, 
 Oscar Salvador <osalvador@suse.de>, Alistair Popple <apopple@nvidia.com>, 
 Balbir Singh <balbirs@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, Barry Song <baohua@kernel.org>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Byungchul Park <byungchul@sk.com>, Dev Jain <dev.jain@arm.com>, 
 Gregory Price <gourry@gourry.net>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Kiryl Shutsemau <kas@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Matthew Brost <matthew.brost@intel.com>, Nico Pache <nico.pache@linux.dev>, 
 Pedro Falcato <pfalcato@suse.de>, Rakie Kim <rakie.kim@sk.com>, 
 Rik van Riel <riel@surriel.com>, Ryan Roberts <ryan.roberts@arm.com>, 
 Usama Arif <usama.arif@linux.dev>, 
 Ying Huang <ying.huang@linux.alibaba.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-btrfs@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 kvm@vger.kernel.org, amd-gfx@lists.freedesktop.org, 
 linux-cxl@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 nvdimm@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-sh@vger.kernel.org, linux-doc@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: YQBPR0101CA0222.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:67::33) To DS7PR12MB8371.namprd12.prod.outlook.com
 (2603:10b6:8:e9::18)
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|DS7PR12MB5982:EE_
X-MS-Office365-Filtering-Correlation-Id: c8bcd587-1e71-40fa-1e74-08df5bafb309
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|18002099003|22082099003|261026121527099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	YUBTXnLvhQC5LD0jDIy3xzkqYdYsGlwseQ8zhdTKYVOW41F0Luw1aST1ZFMKmgLXvehLhvimGtBReQnDw2H6HutlllDNvBGgZP9bZVaJYfvOS47gTIrcoDrNB8W7L0CGCk+j3Dw637nO9anXDgwufKxguvjeY+O5ULsd4uEe3T3m4Y3wfBKgAOf6BiYjhtI0OQ6MbwwjzERhOUsMs3hCSRxMZxai328HdIU3Tcg3otGH3vjGpixdXNEbiU3u1mov8UB6WTXgkUV/cHxp52ALh1VP43I3TbnaU84kaGxeAKRqJE1dz7SAGUch3vCjhYnVkhz2hn7k0KFZLeEOQdug9lPFb0An4SxJLpmAdGfV9kkLKOIxTCIrmzSm4PkA0x7p/4nJD8yx9gLytVxM1ri0LW0PvavSarlUFOaNTK6dtGMFASF4d3+jsNbkhh+hmw3bhdLkSy8YuyQNtHkdF1DDW3CNsOTH1ctIuAMSurJxpwrD4LxrPuAnZ33rqqY9dR5chCGx99jXUIjcUmnflq481d3Cb+MJkmUG0jXi7/qJ88FLcIRkN5yq1vgsB7iXD6RFiYf+k9+8LlinA1BxLRyT0taoVJqI6zcow58aW/74TGDmXLdZX3ACWL1bNyJqda4fsBuKn0Ohn6QR2LzcEKqSVKU7NXWBW0zDyjLzkspP3PY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026121527099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MG9MQ0UxbzFSMTE5eHNaMWN4RXJiNW9TQWcrNHZ2L1YwYTV0RzhKbEFHUXA3?=
 =?utf-8?B?bmZFNk1rR2FFckIwUGRHaFF0dDdyQ3MrYThnajkyRjJhYlUxWlREVE5KajJl?=
 =?utf-8?B?VzlxVkhGTnoyb0FlcTN3VXlxWjJSL2VmU0p4OTd3SE5MWTFTTmgydjRGQWIv?=
 =?utf-8?B?OVcyTEZIL05oT0ZUWUg4UW5CNW9SbXh0TExPNFJtSkwvdldmK3lCUUpMcDcz?=
 =?utf-8?B?RHRnTFdSYW1nRmpIN0JwK0UwSTVQVnZtOXhOaHJCUXFFb2syemZtN29kbWJi?=
 =?utf-8?B?NEkvUTZFT3VXUVVkZmlBU1R0M00razZ0V1BGeFp6NXRueEM3REUyajFFSkw4?=
 =?utf-8?B?WUJ4TXBEck5zZVR1TDMwT2V4dEhuTUtZN0U0U2hSaGQ0VlNFNm1YU25Mb0xD?=
 =?utf-8?B?eHNFL2V6ajFyTnB5cUpTb1JXcUJ1eGI2alUrZkFpdW9WUkNCbjVncHFmam1i?=
 =?utf-8?B?WEtZSWQ1N0tBb2tuSDUzT0FOQWpBZ3BRdmo1Ty9Yd2FPOWlnS3Ryc0haeUJW?=
 =?utf-8?B?V2Ztb0dCTXY4WXVITXd0dDZYZzQydXJQUDk3UTBzcjI0NUE2RGhyNEVwT29B?=
 =?utf-8?B?K000YitLclpnS0F4UGNJTy9WUDJqcVVFYzd0djJ4NnJMcGlVaHg3MDZkS2FZ?=
 =?utf-8?B?SGNiaUFPd05URVIwcWM3ZGtNWWF3Rk84Qks2QXBZYmx3UklrT3Q4b3BFbE9B?=
 =?utf-8?B?OTFucWpLdjFxTWRLQjRwYitsZ2Vac2RwM3lqeWx0RjlOQ3RNTVF5eGU3SHVQ?=
 =?utf-8?B?c2EyalFWTk5BQTkyR0RKdXdCdHV0VlpVVGJSVzZXblg0aXFmOElEZTlzMjhl?=
 =?utf-8?B?OEpYbUlyU3FWQ3JyS0N1bWtYdHlhV25BZHZEZVdCNmE5bmhHMTNvbFpUYnZM?=
 =?utf-8?B?bytKRFNoK3ZqUEZ1cEtpb2lqVEZtK0JMZGlzL0Y3UklISzFDbHBsWDJjRkhu?=
 =?utf-8?B?a3AySnFrcUVuK1Bkbm1JWGJ3b1BFYW5oQkI3NjNwRU1KRklSaCtRenBlTUk2?=
 =?utf-8?B?SGZ3UjRJZEpiQjlyOE53SG4wejRaZmhZT3hybnNrcHJ6K1ZvYmFBQm9kd0NE?=
 =?utf-8?B?VDBRMWgyMGpkWG8rbk9wVmcxajJJWFJ4MUROR2xkMjcyT2RiaUtIT21OMGNi?=
 =?utf-8?B?em52WmRKOXc4YUJiZ2ZtNnVROFhTd1ZKZzlKMnI2RDMwZTBXdUt0SlErUWdI?=
 =?utf-8?B?emN3QXRpeTJGNnIzUmVYcmVFOC8ycXl1M0ZEZFNVVGxZeFFmU1cxTlZTTnlB?=
 =?utf-8?B?cEZmTWFONlkwUzJrYVhiaXl2RnVjd2xjWndycXAxYlBaWkw5ZnJkbXl4Ympm?=
 =?utf-8?B?UmlqTFJsa0R5bm5JYjh0OStOR1NaZkVwTzBRekZhZFQvcHhWa05tc0UxOGZ0?=
 =?utf-8?B?bE54b0VJcXZSTUVNMlZ2ckJDRlYyMWg5b29VMC91TXpxbUhPa0I1ZkRXYUpZ?=
 =?utf-8?B?ejZCNnJJWjhqMU9aclJoUlZPNjliQ0JmaEFWQzc1L2IxZjZmbDJuSWJ2aHV4?=
 =?utf-8?B?cE9PaVEzKzArRTc4QXFaUmxFTk1BbDM4b2VVODdXcmR1RjBLTzQxcXhZWlhJ?=
 =?utf-8?B?aHZRR1hUK3lzZXhwL1FGZVIra250cEt1N3ZIcE9VRmV6MytaYXdQNGZLQnMv?=
 =?utf-8?B?SDZiSml6aHZFUVZEeFBqT1JFNzRLQmU0SkN1Q1BueHl2YmE1cWdqdnloMkRD?=
 =?utf-8?B?YW1GaVBoZnR0b0c3cG0rdkthNlRiei9HaHJrQWp1UFhldFVtMTBHUW1EUm10?=
 =?utf-8?B?T2tBaFEwZmRpZXpsTThTV1d2MC9yVkNNL0U1US9zQkRsaXN5Y1o0S1NiN25v?=
 =?utf-8?B?L1dEUnAwUGkxdG4zei9RN0EvVU9hRmtURnY1bzZFNlgyajcxNFZqZ00wcFRs?=
 =?utf-8?B?TTFOSWtLWXlpY0JRbkRLYVoyNTBQMS9ZQVE4bTVJc2FGZm1kLzl5aTB0bmsr?=
 =?utf-8?B?TW5STUFTRFNoVDE0OWpoT2dSeCtqZUR1WWZuU21XVkE4cDhWY05IbnlHYk1p?=
 =?utf-8?B?YjRPUDZtaE9JYmZSemwxcld6eS9mQkJ3NjcrUERqRU1xL2VsU3VmT3BGbDBT?=
 =?utf-8?B?K3RTU2dIeWFMZ0pQcGRtMG5QWWJMcG1OSm5uY2lKMmcrelF6ckt4NEZVZFI0?=
 =?utf-8?B?emJxVjlBbkNpa3dWM3R4SC8wdDNTam44UWoxK2toVGVuT1Rod2lnUUNvMEg1?=
 =?utf-8?B?VkNQWmhRcHpyQmdLYndXOElMNjl6d3dHdmtNNGMrMW1wWHhBN2FCQUJCYkNO?=
 =?utf-8?B?TWRielVycnNkY0RnalArc01LQUJwQVJyNFNRZktuaGJYUzQ3Q3VLRmtmTW4v?=
 =?utf-8?Q?lqAbyvMejyVqVmYayY?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8bcd587-1e71-40fa-1e74-08df5bafb309
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:49.3104
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BgOhwJFqPwSAF3Ey2m0gcClLzfXGNVbI3WwvTMOJJqHk8Jsj5zctKYoSGImJuYng
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5982

PG_folio, which identifies rmappable folios, is set for all rmappable
folios. hugetlb folios have their own code in rmap. Add checks in rmap code
to ensure only these two kinds of folios can appear.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Rik van Riel <riel@surriel.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Harry Yoo <harry@kernel.org>
Cc: Jann Horn <jannh@google.com>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
---
 include/linux/rmap.h | 16 +++++-----------
 mm/rmap.c            | 10 ++++++++++
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/include/linux/rmap.h b/include/linux/rmap.h
index a74e31d0a7579..e39e5033eb151 100644
--- a/include/linux/rmap.h
+++ b/include/linux/rmap.h
@@ -272,8 +272,8 @@ static __always_inline int folio_sub_return_large_mapcount(struct folio *folio,
 #define folio_sub_large_mapcount folio_sub_return_large_mapcount
 #else /* !CONFIG_MM_ID */
 /*
- * See __folio_rmap_sanity_checks(), we might map large folios even without
- * CONFIG_TRANSPARENT_HUGEPAGE. We'll keep that working for now.
+ * We might map large folios even without CONFIG_TRANSPARENT_HUGEPAGE.
+ * We'll keep that working for now.
  */
 static inline void folio_set_large_mapcount(struct folio *folio, int mapcount,
 		struct vm_area_struct *vma)
@@ -337,18 +337,12 @@ static __always_inline void __folio_rmap_sanity_checks(const struct folio *folio
 	/* When (un)mapping zeropages, we should never touch ref+mapcount. */
 	VM_WARN_ON_FOLIO(is_zero_folio(folio), folio);
 
-	/*
-	 * TODO: we get driver-allocated folios that have nothing to do with
-	 * the rmap using vm_insert_page(); therefore, we cannot assume that
-	 * folio_test_rmappable() holds for large folios. We should
-	 * handle any desired mapcount+stats accounting for these folios in
-	 * VM_MIXEDMAP VMAs separately, and then sanity-check here that
-	 * we really only get rmappable folios.
-	 */
-
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
 	VM_WARN_ON_ONCE(nr_pages <= 0);
 	VM_WARN_ON_FOLIO(page_folio(page) != folio, folio);
+	VM_WARN_ON_FOLIO(!PageFolio(page), folio);
 	VM_WARN_ON_FOLIO(page_folio(page + nr_pages - 1) != folio, folio);
+	VM_WARN_ON_FOLIO(!PageFolio(page + nr_pages - 1), folio);
 
 	switch (level) {
 	case PGTABLE_LEVEL_PTE:
diff --git a/mm/rmap.c b/mm/rmap.c
index 93355f0768544..be72961c6d58f 100644
--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -1464,6 +1464,8 @@ void folio_move_anon_rmap(struct folio *folio, struct vm_area_struct *vma)
 
 	VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
 	VM_BUG_ON_VMA(!anon_vma, vma);
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio) && !folio_test_hugetlb(folio),
+			 folio);
 
 	anon_vma += FOLIO_MAPPING_ANON;
 	/*
@@ -1667,6 +1669,9 @@ void folio_add_new_anon_rmap(struct folio *folio, struct vm_area_struct *vma,
 	int nr = 1, nr_pmdmapped = 0;
 
 	VM_WARN_ON_FOLIO(folio_test_hugetlb(folio), folio);
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio), folio);
+	VM_WARN_ON_FOLIO(!PageFolio(folio_page(folio, folio_nr_pages(folio) - 1)),
+			 folio);
 	VM_WARN_ON_FOLIO(!exclusive && !folio_test_locked(folio), folio);
 
 	/*
@@ -3165,6 +3170,9 @@ static void rmap_walk_file(struct folio *folio,
 
 void rmap_walk(struct folio *folio, struct rmap_walk_control *rwc)
 {
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio) && !folio_test_hugetlb(folio),
+			 folio);
+
 	if (unlikely(folio_test_ksm(folio)))
 		rmap_walk_ksm(folio, rwc);
 	else if (folio_test_anon(folio))
@@ -3178,6 +3186,8 @@ void rmap_walk_locked(struct folio *folio, struct rmap_walk_control *rwc)
 {
 	/* no ksm support for now */
 	VM_BUG_ON_FOLIO(folio_test_ksm(folio), folio);
+	VM_WARN_ON_FOLIO(!folio_test_rmappable(folio) && !folio_test_hugetlb(folio),
+			 folio);
 	if (folio_test_anon(folio))
 		rmap_walk_anon(folio, rwc, true);
 	else

-- 
2.53.0

