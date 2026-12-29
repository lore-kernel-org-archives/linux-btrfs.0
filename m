Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569356;
	b=S7uxEa/xmGXTJwCrldyMFpMrhbYQLTAxXJxbXYEVaVki8vYFGou4YSdpPq/uf7Hjx4vk
	 JGzt/jfsgl4JC8q0GXXnKEn28IAAtLg7VKyhHU2gg2CkLmTUrt+WFyAON48YzJNWFU+TS
	 tT9JW98dUNzqa3ev7OEkx6pFhz+vv8RBEpNEc70EZQkyiuZXC2twZi9CMVj6y0lPLQFXY
	 ZHWZtqxGM9qO8vdtZs3XNcctVF7pZq4SjegRxw74E2xlafCgW0hJCZ28mR1AeVA8aLl3R
	 oicfCpWMkp+6IfbNpg28JcUao54UqFbRAYIQ63miY9T6ThigT1e9NZgo3iwFin8psng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569356;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NxGQjpAP49qnGQjVonsK01+XfDdIU3H11+ezGNr54Ns=;
	b=0QVYaZTpWou3bmJqYcGCizKYfuLCKDiD2lVL5CgBovUeZQqqE1tW/Qu+ofDHMv2mUjTN
	 rsmeRog48Xuyw2kfXudfNURge1iWONss0mzghdJj+RT5W7T8EhtCH24xypbFrgujsOCVQ
	 Pbvjp66MDO3Bc+AQfdLxhpAiumgSc66xioEBrEwF1bzREN7JCIDQJcl57bQMRQEdY+MBP
	 eePwVC0u7mbVxW0270b6v9N1ZZuCE6YEyyiSvyikf1HBDOLguoNha+TyIWPa0vglzJ0Db
	 JmhMrnkux45UjPVGrsNoBsxXVdcU73RFTbTimbGJYmx9MV7EVkADrfOmnxkIg9Ec5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DQkHh7cG;
	arc=none smtp.remote-ip=95.215.58.133
Received: from out-133.mta1.migadu.com (out-133.mta1.migadu.com [95.215.58.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6965606A683
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 18:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6965606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DQkHh7cG
X-Envelope-To: linux-btrfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cMC2fPpSou3cyK4iCNhiNzr9gvZRffBr/Yj5ssAqwyg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798569353; v=1; x=1799174153;
 b=DQkHh7cGNa8f4L2rqocXymX081Zm+H8alAqPLM6ZcslFLJFNSFLqJ3LvV+LhpD79Txjo+HdB
 nFLhIYJXWy5eAw16CD3go/sp9eoLZkKXifgmKW7A1PIMrQM4y5ZamzaDUW+6mXsI1pky2MQV1uq
 +MBJe+XSSuBrEGXzHdmCliSQ=
X-Envelope-To: linux-btrfs@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 626fb8cbd591fee9;
	Tue, 29 Dec 2026 18:35:53 +0000
X-Mizu-Trace-ID: 626fb8cbd591fee9
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Zi Yan <ziy@nvidia.com>
Cc: Usama Arif <usama.arif@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Hugh Dickins <hughd@google.com>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Barry Song <baohua@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Byungchul Park <byungchul@sk.com>,
	Dev Jain <dev.jain@arm.com>,
	Gregory Price <gourry@gourry.net>,
	Harry Yoo <harry@kernel.org>,
	Jann Horn <jannh@google.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Matthew Brost <matthew.brost@intel.com>,
	Nico Pache <nico.pache@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	Rakie Kim <rakie.kim@sk.com>,
	Rik van Riel <riel@surriel.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-btrfs@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	amd-gfx@lists.freedesktop.org,
	linux-cxl@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	nvdimm@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-sh@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH for 7.6 23/26] docs/mm: document procfs and pagemap behavior for non-rmappable pages
Date: Tue, 29 Dec 2026 10:35:45 -0800
Message-ID: <20261229183546.2500940-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261216-add_pg_folio-v1-23-ee31b3b253a3@nvidia.com>
References: 
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 15:03:14 -0500 Zi Yan <ziy@nvidia.com> wrote:

> Pages that are not tracked by reverse mapping (PG_folio clear, e.g., vDSO
> or driver-allocated pages mapped into userspace) no longer maintain a
> mapcount or contribute to NR_FILE_MAPPED.
> 
> Signed-off-by: Zi Yan <ziy@nvidia.com>
> To: Andrew Morton <akpm@linux-foundation.org>
> To: David Hildenbrand <david@kernel.org>
> To: Jonathan Corbet <corbet@lwn.net>
> Cc: "Liam R. Howlett" <liam@infradead.org>
> Cc: Vlastimil Babka <vbabka@kernel.org>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Shuah Khan <skhan@linuxfoundation.org>
> Cc: Randy Dunlap <rdunlap@infradead.org>
> Cc: linux-mm@kvack.org
> Cc: linux-doc@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> ---
>  Documentation/admin-guide/mm/pagemap.rst | 12 +++++++++---
>  Documentation/filesystems/proc.rst       | 13 +++++++++++--
>  2 files changed, 20 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/mm/pagemap.rst b/Documentation/admin-guide/mm/pagemap.rst
> index f000296e5ab37..b48960de5d272 100644
> --- a/Documentation/admin-guide/mm/pagemap.rst
> +++ b/Documentation/admin-guide/mm/pagemap.rst
> @@ -50,7 +50,9 @@ There are four components to pagemap:
>     process. Bit 56 is clear when any page page of the larger allocation
>     is *maybe* mapped in a different process. In some cases, a large allocation
>     might be treated as "maybe mapped by multiple processes" even though this
> -   is no longer the case.
> +   is no longer the case. For pages that are not tracked by reverse mapping
> +   (e.g., vDSO or certain driver-allocated pages mapped into userspace), bit 56
> +   is always clear.
>  
>     Efficient users of this interface will use ``/proc/pid/maps`` to
>     determine which areas of memory are actually mapped and llseek to
> @@ -62,7 +64,9 @@ There are four components to pagemap:
>     (e.g., THP) is mapped. In these configurations, the average number of
>     mappings per page in this larger allocation is returned instead. However,
>     if any page of the large allocation is mapped, the returned value will
> -   be at least 1.
> +   be at least 1. Pages that are not tracked by reverse mapping (e.g., vDSO or
> +   certain driver-allocated pages mapped into userspace) report 0 even when
> +   mapped.
>  
>  The page-types tool in the tools/mm directory can be used to query the
>  number of times a page is mapped.
> @@ -183,7 +187,9 @@ LRU related page flags
>  9 - RECLAIM
>     The page will be reclaimed soon after its pageout IO completed.
>  11 - MMAP
> -   A memory mapped page.
> +   A memory mapped page. Not set for pages that are not tracked by reverse
> +   mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +   userspace).
>  12 - ANON
>     A memory mapped page that is not part of a file.
>  13 - SWAPCACHE
> diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
> index 8696359b06498..5c7c4c3337fd0 100644
> --- a/Documentation/filesystems/proc.rst
> +++ b/Documentation/filesystems/proc.rst
> @@ -525,6 +525,11 @@ average number of mappings per page in this larger allocation might be used
>  as an approximation for the number of mappings of a page. The PSS calculation
>  will be imprecise in this case.
>  
> +Pages that are not tracked by reverse mapping (e.g., vDSO or certain
> +driver-allocated pages mapped into userspace) do not maintain a mapcount.
> +Such pages are accounted as "private" and contribute their full size to PSS
> +even when mapped multiple times.
> +

This makes the vDSO show up as Private_Clean in every process, so it looks
like memory that only that process uses. Could we account these pages as
shared instead, like smaps_account() already does for non-present entries
("maybe shared, but not sure how often")? That would also match pagemap,
which never reports them as exclusively mapped.

>  "Referenced" indicates the amount of memory currently marked as referenced or
>  accessed.
>  
> @@ -722,7 +727,9 @@ size, in KB, that is backing the mapping up.
>  Note that some kernel configurations do not track the precise number of times
>  a page part of a larger allocation (e.g., THP) is mapped. In these
>  configurations, "mapmax" might correspond to the average number of mappings
> -per page in such a larger allocation instead.
> +per page in such a larger allocation instead. Pages that are not tracked by
> +reverse mapping (e.g., vDSO or certain driver-allocated pages mapped into
> +userspace) do not maintain a mapcount and are not reflected in "mapmax".
>  
>  1.2 Kernel data
>  ---------------
> @@ -1191,7 +1198,9 @@ Mapped
>                files which have been mmapped, such as libraries. Note that some
>                kernel configurations might consider all pages part of a larger
>                allocation (e.g., THP) as "mapped", as soon as a single page is
> -              mapped.
> +              mapped. Pages that are not tracked by reverse mapping (e.g.,
> +              vDSO or certain driver-allocated pages mapped into userspace)
> +              are not included.

Does Mlocked need the same note? mlock_pte_range() now skips these pages,
so an mlocked KVM vCPU mapping, for example, still counts in VmLck but no
longer in Mlocked.

>  Shmem
>                Total memory used by shared memory (shmem) and tmpfs
>  KReclaimable
> 
> -- 
> 2.53.0
> 
> 
