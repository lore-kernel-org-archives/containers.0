Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443325;
	b=q0SDi40B7IvtXm2vvvNn8pKerkNFPP/CxhpFwLNkJjobRGhSDO2H9v7krmvX+LTjTHxi
	 vcHPJki2PVLLcrwJNY53Ysf8j50x2/aNAwqV4D/EyXME/sUnAizo+JwaUpYpc2lxNSyEr
	 2+qnBEtSc30LRxOG85Ic/pK7k4KKIo0LgWZC69odGKXND9l4GOqRH9wdG6zYuhCS7VHEM
	 Ium20T2w+9snJegeXTE6HduzgPzGg62Nr55NtEoYFfgbxtz8vpONE+TlMld+StIBqJ5xm
	 ViUwIMykLfsOzpQxE7sG7onGJ7b8yZqbyt7B18jmDadnrtBIblo4Az/KPsB9spXpKeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443325;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=iVX/rvpone5agAau8E3+l8I3bJ9Z9ZdIz/ukPHKsTEE=;
	b=0v0+7fKkVwICUkcuKksbue41oVA/5aWK4Ftgj/Y06vSIDvHIbyWjcQkpakYFy7d2NTt7
	 0y1I9rDQlUjIZaG9KzX5bTPEtQ0tPuZOSj3Fm9Pevv/UhXcrts5LBE1i9quNPPtcTbM75
	 kZgwuSZ5pnD59vbrqih58ZbEhTn5TfUZdY59+DGV/LrWm/V1fCYpNSIEA4B5He4FACon8
	 hs243aU+C1Go/jwLz73tQPP1ErGhqyQsfgESmvQN8MaAeXB7wPbj5VOQsTXF/NnZ5PaYq
	 zKsdAqGMkrD0aHN6ByebdwT8mwNPRH8+ueU0yzoYyHp+1m74k4hRMuP5Nr5gZHfSxUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKNOQp9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9625F606A332;
	Sat,  5 Dec 2026 04:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKNOQp9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC371F00A07;
	Sat,  5 Dec 2026 04:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443325;
	bh=iVX/rvpone5agAau8E3+l8I3bJ9Z9ZdIz/ukPHKsTEE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=EKNOQp9lzZh6vGPRANSChvaJwsYqWoJRI6M56nnP7oCoypG7XCahZKB3MPGIm9Ayt
	 B/eqcRgh0omORDE0seSsFirly53FSyjkZvyL/Wmrrg58Vx2Itmwd8X/3SP99kwierA
	 dt3/NOKLlb8dfqVpQTD6jNBhjKEeeKEjG+7eYFEnr8yw5SrVV8BFSOq4nNPr2FIYqs
	 eiwKcIVJflY8JAc0Zh/6O0GSkUe6SZw6MRvnJk1T701m3cDN3USGlfYeptDZDwVt7n
	 lf7reTp9aVpIMDm9O5wRPgUgec9kC3804dYX4TZyjWCd1eEphTxwiIQRWoBrBRCKIg
	 dzA8IC6ItVNDg==
Content-Type: multipart/mixed; boundary="===============1727597489792195120=="
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <365dd57788b38361b492e0624f72521096a60f3bdd5c55e7d375649d6bac7160@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-2-jarkko@kernel.org>
References: <20261205032633.1702772-2-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 01/28] userns: Factor out idmap validation and commit helpers
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org,bpf@vger.kernel.org,containers@lists.linux.dev,linux-api@vger.kernel.org,linux-arch@vger.kernel.org,linux-doc@vger.kernel.org,linux-fsdevel@vger.kernel.org,linux-integrity@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-mm@kvack.org,linux-security-module@vger.kernel.org,aleksa@amutable.com,alex@amutable.com,viro@zeniv.linux.org.uk,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,luto@amacapital.net,arnd@arndb.de,baolin.wang@linux.alibaba.com,bsegall@google.com,brauner@kernel.org,daniel@iogearbox.net,david@kernel.org,dhowells@redhat.com,dwmw2@infradead.org,dave@stgolabs.net,dietmar.eggemann@arm.com,eddyz87@gmail.com,emil@etsalapatis.com,ebiggers@kernel.org,georgia.garcia@canonical.com,giuseppe@scrivano.org,gnoack@google.com,hughd@google.com,ihor.solodrai@linux.dev,mingo@redhat.com,jmorris@namei.org,jack@suse.cz,jgg@nvidia.com,jlayton@kernel.org,jolsa@kernel.org,john.johansen@canonical.com,corbet@lwn.net,josef@toxicpand
 a.com,juri.lelli@redhat.com,kees@kernel.org,kprateek.nayak@amd.com,kpsingh@kernel.org,memxor@gmail.com,lennart@poettering.net,liam@infradead.org,manfred@colorfullife.com,martin.lau@linux.dev,matt@bobrowski.net,mgorman@suse.de,mhocko@suse.com,mic@digikod.net,rppt@kernel.org,neal@gompa.dev,oleg@redhat.com,paul@paul-moore.com,ptikhomirov@virtuozzo.com,peterz@infradead.org,rdunlap@infradead.org,serge@hallyn.com,sergeh@kernel.org,skhan@linuxfoundation.org,song@kernel.org,stephen.smalley.work@gmail.com,rostedt@goodmis.org,vschneid@redhat.com,vincent.guittot@linaro.org,yonghong.song@linux.dev,zygmunt.krynicki@canonical.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:01:58 +0000 (UTC)

--===============1727597489792195120==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> userns: Factor out idmap validation and commit helpers

TL;DR: Commit message only: it claims "no functional change", but the
extent-limit check and the map_write() error-path cleanup were rewritten. It
asks the author to say so and explain why they are equivalent.

>     userns: Factor out idmap validation and commit helpers
>
>     map_write() and its permission helpers validate extent ranges, check
>     root and unprivileged self-mappings, translate parent ID ranges, sort
>     extents, and install the resulting map inline for procfs text writes,
>     preventing non-procfs callers from reusing the same validation and
>     commit path.
>
>     Extract idmap_maps_root(), unpriv_idmap_permitted(),
>     validate_and_insert_extent(), free_new_idmap(), resolve_new_idmap(), and
>     commit_new_idmap() with no functional change.
>
>     Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

This isn't a bug, but the changelog says "no functional change" while two
spots are rewritten rather than moved.

The extent-limit check went from:

    (new_map.nr_extents + 1) == UID_GID_MAP_MAX_EXTENTS && (next_line != NULL)

to:

    new_map->nr_extents >= UID_GID_MAP_MAX_EXTENTS

so it no longer depends on next_line.  The error path in map_write() also
no longer resets map->forward, map->reverse and map->nr_extents.

Could the changelog say briefly that these two were changed, and why each
is equivalent to the old code?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============1727597489792195120==--
