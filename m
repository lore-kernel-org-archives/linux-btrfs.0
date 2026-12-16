Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451423;
	b=f6eldKAT9sRCZ1/b5esZFlT4mBZZ9L4WRMvgJrj14g9b3K5VDw4rMTPnTeHi7GhzXdiJ
	 aRlNlMItn2yzQyUPbvGEaSPQCJjYjVwozH+mVd1jh5+hl2uEd9QakNKW5yuQcUGwczdYK
	 m88aaEOYmdVSHKfJn3vwjJHoVXLdWKEkB9rtmlS0X5nZf6U2O4/neWArf/fsqbUR7tnUi
	 m74eLuL7SX/VUx3HfPeEZqLqPJp6ibyfroYlZDQqxRLeRLQFFMjojpcemtmfejeR71Jx6
	 4mt/w5MrcGGjC41/+MDd8ABtCwawCW7xVrinE22N/D6+eadGD4ABcUh2k4lpxEcgZ0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451423;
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
	bh=HnWeUtUSqmbQEFUPuryDJCw+dQohyS3dGfAFlXp7X9s=;
	b=NzhTqAb5sdQl0QqNBGXL8saTFhUf1TNdjRfMHwjqSwV8z2UnDsrK+gZMvt/EHuWIzImk
	 edrH04a1biz/OI+WWauqcEd5xMXCyTkQGTb+7o+9XShzaJxO8rY8d/q7pDB4FK9dG6YXS
	 yifh0KP7tJQB9KyUYl1vREVHw9GKflYMNNv1I/en6xwgio2zZEqcqHm31PmZZLjZYNjpH
	 jgHtYSGXB1ZxYR9hJCIBg9R8L61dUQoeHGq4Q8kR5VCxEldJoGYSRO1U0NUbf4vF5dnHk
	 S53tsnXgXnQaEQb5FmYaWUmjtncEcaVp1LRRfquAIdXypqeQHXldoQ+Pwfwu6KUeQBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DQpDHspy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.19
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012019.outbound.protection.outlook.com [52.101.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9C560A2633;
	Wed, 16 Dec 2026 20:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9C560A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DQpDHspy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e8haH+IbxBxJkm57uCbb8MJXVTTyzVu78v3k5pdDRdr+zgQGjlFOak5fWodoXqSC0UsvExzmlyLjpfQpjVxA0Wo5O8xSxFsZIFNkp45yTOtljvN5ydijCN9Yna+1gLbOa1LbwMS64628FzzjpvgdwcUD0a8K4zPcs3TdgMEXVeEnH5BwH7A/sAUS3DFS2BVM3bym8FCV0CCN0C3XlDhD1gxB6d16wMlr5dvpB5xkzOqd1BmQU1MWv3FfU261GfrqrZz6tnA+tY+79MpyGnycx/J2yudDPST/VDiArJ54ig2eNkdZ5qj+wzunXL4Yrn508p8DaJqnBC6C90t+JLk3xQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HnWeUtUSqmbQEFUPuryDJCw+dQohyS3dGfAFlXp7X9s=;
 b=q0SUZYIfVvMFrfktYnw3yeLNamC/O65XqjGcPgjpw8aoiBoGCsF1vDdtBBYovAv5uAK8tocfPKBYVMxGbGEnOKyvWub52zqkEa60JPA+E9jbu8wtpl8j7xV83NG6g4SoJgHaf0MBVmbgLEsPpL27Rv1WtDMZw1CVpPE/JvOpceAyfdRnAw4VTckVIHFpruU+n2X7zfXrv6P6X1UUij/nLKgM3pzxfXChUWVjd+A0QwC2jHF4Ppi885+IryapU1bJK7qmuJToQ+00Q/3asIYmdqrlLrZ3bsGsLWnsDfd9mK2wcqlS11K863djabG9BdkIr/HDRbRLHPNDF//z7xq11A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HnWeUtUSqmbQEFUPuryDJCw+dQohyS3dGfAFlXp7X9s=;
 b=DQpDHspys7kWszegfWrtUEtxwQAMH+r5vCarHjGkZj4ovgu5MTybTUHMmRzN0IBNpiRi0QoxwrIMvmpwKom+IRIIp/Y+cwsg0f4VuEwwMbHTw6dqYV62HI1P5SR2nJPl1kEQI84zezW7idjbnZA8jrhintUimL4f0IrbtQX9J3H0AAe8ZDIEaP5KuGoz9Lb7lxufmCqrI3w5KQ/Sas5z9bvgh5UUsK/tg9jVuwvBWdt4Fs2qSlpZqf+aefNWQN1aRz/PTdKqzop609IXT6TCTlcBEHgrSzr08DTM9UFRLZiJOydKiH0wgEIYytUb7DchzAb61PWZ7Bqk6ansiN9dkA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS7PR12MB8371.namprd12.prod.outlook.com (2603:10b6:8:e9::18) by
 PH7PR12MB6859.namprd12.prod.outlook.com (2603:10b6:510:1b5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 20:03:34 +0000
Received: from DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a]) by DS7PR12MB8371.namprd12.prod.outlook.com
 ([fe80::23d7:9e07:1de8:d80a%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 20:03:34 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Wed, 16 Dec 2026 15:03:05 -0500
Subject: [PATCH for 7.6 14/26] mm/zone_device: set PG_folio in
 zone_device_folio_init()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-add_pg_folio-v1-14-ee31b3b253a3@nvidia.com>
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
X-ClientProxiedBy: YQBPR0101CA0170.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:f::13) To DS7PR12MB8371.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS7PR12MB8371:EE_|PH7PR12MB6859:EE_
X-MS-Office365-Filtering-Correlation-Id: b31e64a5-6845-4079-0638-08df5bafa834
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|11063799006|56012099006|22082099003|18002099003|261021121427099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	+uDSPAxogz68HC9ITtF+Pqn4kR+oXcStKXCk//15hwCuFYYSZgB17577lkyHoEEuSA/rvitWQh6kwUOjI8PYl6LT4fp4gpjVC0Fr3MNRTpbgLvuagPJ3D6V3aLdzpoXNnjNOvdS6vPLfof2E8ioAMWYOgyBFCrXLojF/lnksNh3qj4qFxgDMw40NjgiPZRGlMK54eIRvVdCq0JJba057s/Ebi/IGw4PdrJ2xGNIG9kP5uo5jcjjQtCN3ug21LuQFMuoZXsnEzaroQ7WeqI9AIxHLJHkBZjvCfHF7wagd7DhaNqt58H/GL/soqH7SyHIN8ZokwZbvagOCXcZEWZbqQtMuR5igVaXe+SlbK3NC6pnBx+BJ3JW1NKCZQxldcqyz9Z3NG3pY16K1DVuJUckeKYneZj+gZyN8IMReZ2xQAzouuEXp634NpJmI8eK+jrjhkgGSYnOO1DeEzhGrWhWAkDXuEU1qfSoqUtr8Jl8SH1Mi1cQ9s2uDNKSpumKOJ7UG+4eX2zhZP/+iUpa2ui94lzhmqgclncMQ5I/u4Ly3UTjSzo9yCNw3o/M2mhsF7Ovyt1wuVJHamDC6umh6mwEfFFDQbFvHNpFXvgLW3Y4nWDdy4js8/jRVAthZDfeGXHea9O1X/0hAYAPEQoG3bOuUW/Oq2AvVrZSwgHy46wIU9EU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB8371.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ekdpcktqVHJPWUhQREwyVWpPMnNvTk1CN1BuMlZkdWVjT3dpL0FpbUJnS0hL?=
 =?utf-8?B?UE1kR3ZYVjVFbE9GWnc2UTNSSWcwNGVVVWorbmRSd2k3UEhEK0ZqMTIyK055?=
 =?utf-8?B?QVBKNUQxUVZGSGRqM3FiRE90REpOdTNxeDZzc0luaHZHeCtINTdydy9UYXh6?=
 =?utf-8?B?UmtJVzljSGd4dXVzTzBJclNXdFBZMVFsczZuZXF6V2ZhVHE2MnA5L3lQaW1j?=
 =?utf-8?B?RFZFVnlMejZtTEFZbjIzaW10MDVOV1ZMQmVZd3ZaT1F3bWZrMFNxQUFObVBD?=
 =?utf-8?B?VVAra3ZBc1o0ek4yb0tRNHNyRnE3S1E4OG9BODFBREVZSllvRGx0b0IwQkEx?=
 =?utf-8?B?azQ1N2J1YmtacWU0ak4wSWFjRXg1cXVNVGNQWFhBTjlzdXo1NFRrbGUxWkZ2?=
 =?utf-8?B?STNVYW8zMlROdVZpK0Q4U3BuMjBJZm5Ecm4wV0VEU3RPMW9yVERPZnhZTHZh?=
 =?utf-8?B?N1g4cDZ2b0hlWi9BR0dreitCb0pSRXB6MW00c2RJTkp5L2tTVlFCelZjRUd4?=
 =?utf-8?B?Y242ZmI0NFdudU5kYTlVYWJkZWRhamk2aTFmKzdkN1ZnWVpJKy9pb3lHekV5?=
 =?utf-8?B?UFVIa09UNG80MFFhemlTRFZBQ2NxemhOR21oZ1VnNXFtYkhwb3Q5Mk1HWFpB?=
 =?utf-8?B?eGR2R0FhTmxQWnBHS1hONzlpRUpteGI1TGg4YzlCWTljSXY3VEtjajdDZ3Ax?=
 =?utf-8?B?Ty9ZbUtnQ0llZEZmODZQSG9DcS9BNTZBWVJYWllVUXBMZE5CQ0F3S085R1lE?=
 =?utf-8?B?QlROQ0Y2YlR3YVM4WHk0R3VPV3RJamNVR2dEYzUxR3pnYkNaTUFUalhUMHd5?=
 =?utf-8?B?eG1UOHk3ODBnUC9uMFk5K3BlbmQrNEQ1WFF5TW5reFd1SDBydldQNUVqL1B6?=
 =?utf-8?B?U3VoalI3b0hEbjNQMWVMb2plN2YvdGRVSm5pMTl5S1IrbHpZRUcyOVpsS1c5?=
 =?utf-8?B?M3VwUWF5czZTdzFXV24yanNhalJVRW10N0JwTlVFdTdrZTBzU2NlTnJobHpR?=
 =?utf-8?B?eTd5RXU0MEhGRGthbGFkalgxaUVWQlZqeTFXczFiVFNUK09IeS9BcDhiTWtv?=
 =?utf-8?B?RG4xdG9jdVlFNUs0bDY2Q1hoN2txYUl4TTJ0cGVvTUpuWW82UUhBUkUzS1pC?=
 =?utf-8?B?emsxdCtwZVpEWGU3LzBUbm1adEdVM2lia3BtS2N2eDhSUENER3JreEdBcDJH?=
 =?utf-8?B?dCtzWGxWaGtrajIvQzVQR01wY1NabWJGUk5rNUl0SEVsOGcxMVFyOXRWTzY2?=
 =?utf-8?B?UWlpV3RxQ1BCWVBKb3BESFFMZk5hQTZLTlNPRzJFNGNKeVRkQ1lla1hSTHVS?=
 =?utf-8?B?STBaNkE0azJ5RGVMQlFYOG1DRTlXNEUyUDN4L1VVNFdCc0E0K3o5RGRQTXQv?=
 =?utf-8?B?R0NsMXRETklDU2xUajIzTTF2TW9jSVBIbFZvWVhSREZRaGJiUEtCOW8rbGdC?=
 =?utf-8?B?WHNwYnc1UmFDa3FGenRmbjhjVzluaUJIM0lUMFppdm1IUS9JQjZab1h5OFk0?=
 =?utf-8?B?QWdQRDI2by9ROTBJZjNtT28yNjU4YkhuTGthczBKcEFoSW9WaDFhUC9ITmc4?=
 =?utf-8?B?UXdPR3RwWDkzOUVhM1M1anJSbmZRcFp5dndwTHdLSmxiYlNNNUhpVFpLdUJ3?=
 =?utf-8?B?aHo0M1hmSFVLS21hS2ZtamM2WlQrQnIzVHBMOVpDdXVNK3lHTUZmbWJGUllC?=
 =?utf-8?B?eDk0Z3B1MkREQWUwZHE1VUN0WTVFZmVYNEpaMzRpNGdNOHNDMkZ1VzI4dUtU?=
 =?utf-8?B?dGJadVRjQ0I3M2pDc20wN3Y5SlJPRjdUK3dkeHFCbzY1LzNyUTY0RTZZeFZp?=
 =?utf-8?B?ZTVEbFBhdDdYUE5Yc1pPbVc4Z3J3YTVJMkVseWpXc0tLR1BxNzFRNTN3eHhI?=
 =?utf-8?B?Mi82ZHU2ZURZSFlPK0xGMG1UWnJjZG1FQ0d6OTBscFBwZmpIdU1kNkRRYVZC?=
 =?utf-8?B?RDBUTHJnWDV0ZGhMRnV2bmZBSnhieXpCbDFjWlN6UnIvVFZ2STh6SHJhdlRn?=
 =?utf-8?B?RzRLQmtrOWExNlVnVnFpY0pIVFJFYWMybVU4Mll2TWVDUThEcVlHVHpaQXRj?=
 =?utf-8?B?WHBPek9ubHc3TDEyQWUwYmtqVUUrTlRBeitxbGlWcStySS80UU02S0YwVUN4?=
 =?utf-8?B?MmVSSU5GY1dGNVVXOFBNVGFwSGl3cjBaMmRxblJaaUx5SXU5bHBSYUJWU0pQ?=
 =?utf-8?B?bEVISWlGd09FMzJMMEE2VlhEYUNyQ3pZOVpxeERJb0dBemF5V1RXWnNtOUVt?=
 =?utf-8?B?b0RMUFhlcWVVK3dsanlWeWhMRVNnWkNROWRTUmtSaEVuR0RYbVZsaS84bjI1?=
 =?utf-8?Q?Qp6S2YrBNzPjblmw9w?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b31e64a5-6845-4079-0638-08df5bafa834
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB8371.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:03:31.1088
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h8JnOVQvSd52KPUIU5xJv+qOO9R0iAn5Rz4CSWSTbEueOn/+GYCwMJToEr0dG7JP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6859

zone_device_folio_init() is used to initialize device private and device
coherent folios. Set PG_folio for them.

Signed-off-by: Zi Yan <ziy@nvidia.com>
To: David Hildenbrand <david@kernel.org>
To: Oscar Salvador <osalvador@suse.de>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org
Cc: linux-cxl@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
---
 mm/memremap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/memremap.c b/mm/memremap.c
index 5d979f0d83219..f8ba2b4bda5af 100644
--- a/mm/memremap.c
+++ b/mm/memremap.c
@@ -509,6 +509,7 @@ void zone_device_folio_init(struct folio *folio, struct dev_pagemap *pgmap,
 		 * including page head.
 		 */
 		new_page->flags.f &= ~0xffUL;	/* Clear possible order, page head */
+		__SetPageFolio(new_page);
 
 #ifdef NR_PAGES_IN_LARGE_FOLIO
 		/*

-- 
2.53.0

