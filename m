Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022094;
	b=k3ZHVSPuUKlzM6ED1OWF6+gS/aNrhYGhxwlOLCPxJN8MQxa5XK7rpdWvUinCEo9C5WVF
	 Ry0jiGBEnkbcFJSBiuECYn/NYRt5weNw2YcTKWQ3YuT2p1BTrcVlgTC1wYqTzTTbBfUI3
	 TMK2vtlxftfPCXrLsgtHVnYm0HpdxFtx3goLuCGpuXzXqPZ8/6O81bpNUfnA24wT4XMHF
	 zhz15OtufZTDLlGhJbSHwVndP6RPS/BGnuvPJC8dCnHSmoYY0s2Gl0dEC6whdJqFDEikw
	 u7LZiM6w2vzLkgLv+4EuJ8qXS7jFcL2FrXiOhUvjKD2sqTOewCl8yQLt2pb4BO2axOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022094;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ARUbyOW6oDdqHU2Am5c0RFGp7MqPYOgntEFcH1qv1Yw=;
	b=E0chqKawBftDWdY5VboJNu15wuVlef0bcvcqfrxmcvKMeTP2lJxYSTv5I5JriNvPbS+H
	 d3IRSMHRzzjW6BOrlfe8I3iRYwqVXoO0z928G6zvYWO/g9tzqbbEr0ehHXZ6HAuyv/wTg
	 BU3W1BIxEhyQ62Jc5FGpT/nV2n6PpvZk/F4P/7euIsZg3qeVq5+mHdHVKRf4dDymMo6O7
	 pRzJtrqsOb5Po0wTIZLmju0rvehQVPpFwcrVWFdZCy+WW7l5KpjaLzR2p816nVjOxnpf8
	 9vrGNg46HmVuf+25PzsUtW5uDvrFhNL+z2Uw/TFiKDZqalxiJhWwOd9/E5IepFBTGgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNhK8fkn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4CC49606A31C;
	Mon, 30 Nov 2026 07:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNhK8fkn
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 04F4D1F00897;
	Mon, 30 Nov 2026 07:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796022093;
	bh=ARUbyOW6oDdqHU2Am5c0RFGp7MqPYOgntEFcH1qv1Yw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XNhK8fknodkDoaWHtAWMGTItoqk+iQFMoqsmWDgo+W3ZvtiZRlxJOS7aSY/7qdynm
	 RsEkDvyrPkkni4CK0wNz6Auat3YDshdAMx3R43cJXuB/St02BDpqnqy9QQhoWpr0l4
	 XaLUwL5hhrJ6QaWObuQWTkbOHI9khxsqI/Q38nG67Atrfjbq63jENyaWWR0iv6D0X3
	 iAD9DYlFnmg4rWhKg0BKNYvJYJQ4cuWbzwt50oAYw2Vntka/bfwQWaZ1mFB2vdPy+F
	 qoslJXYaKj/1z7TGD0X8h3Y6iZAPmu8SXl7+1tpqpjEY5P3oEXmk9ATxJPDE24aEy4
	 dDuUckzaaZWHg==
Date: Mon, 30 Nov 2026 09:01:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	David Howells <dhowells@redhat.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	Hugh Dickins <hughd@google.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>, Kees Cook <kees@kernel.org>,
	KP Singh <kpsingh@kernel.org>,
	Lennart Poettering <lennart@poettering.net>,
	Matt Bobrowski <matt@bobrowski.net>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Neal Gompa <neal@gompa.dev>, Oleg Nesterov <oleg@redhat.com>,
	Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v8 28/29] selftests/userland: Add userland test suite
Message-ID: <aw0fSTHHo9vMYyEH@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-29-jarkko@kernel.org>
 <awzSm7-0rV-fR9bx@kernel.org>
 <awzh6QL5y30wmTHr@kernel.org>
 <aw0cgk4LT71qxZj1@kernel.org>
X-Mailing-List: containers@lists.linux.dev
List-Id: <containers.lists.linux.dev>
List-Post: <mailto:containers@lists.linux.dev>
List-Help: <mailto:containers+help@lists.linux.dev>
List-Subscribe: <mailto:containers+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:containers+unsubscribe@lists.linux.dev>
List-Owner: <mailto:containers+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw0cgk4LT71qxZj1@kernel.org>

On Mon, Nov 30, 2026 at 08:49:42AM +0200, Jarkko Sakkinen wrote:
> On Mon, Nov 30, 2026 at 04:39:42AM +0200, Jarkko Sakkinen wrote:
> > On Mon, Nov 30, 2026 at 03:34:23AM +0200, Jarkko Sakkinen wrote:
> > > On Sun, Nov 29, 2026 at 01:58:07AM +0200, Jarkko Sakkinen wrote:
> > > > Verify the userland_open() control object, namespace sharing,
> > > > mount-namespace configuration, waitid(P_USERLAND), pidfd_send_signal(),
> > > > and userns_set_idmap() uAPI and security invariants across privileged,
> > > > unprivileged, SCM_RIGHTS delegation, and edge-case scenarios.
> > > > 
> > > > Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
> > > 
> > > 
> > > At https://git.kernel.org/pub/scm/linux/kernel/git/jarkko/linux-tpmdd-test.git/:
> > > 
> > > 	$ make
> > > 	  make help                 Show this help
> > > 	  make list                 List available defconfigs
> > > 	  make download             Prime the download cache
> > > 	  make sdk                  Build and cache SDK toolchains
> > > 	  make configure            Force <BOARD> configuration
> > > 	  make savedefconfig        Save minimal <BOARD> defconfig
> > > 	  make linux-update-defconfig Save minimal <BOARD> kernel defconfig
> > > 	  make build                Incrementally build <BOARD> (FORCE=1 to run again)
> > > 	  make userland             Build <BOARD> with userland trees (FORCE=1 to run again)
> > > 	  make ssh                  Open an SSH session to <BOARD>
> > > 	  make burn                 Write existing image to DEVICE (does not build)
> > > 	  make clean                Remove build artifacts
> > > 	  make clean-sdk            Remove cached SDK toolchains
> > > 	  make lint                 Run linters
> > > 
> > > "userland" target builds a a hybrid ISO containing a bootc/composefs
> > > based OS build, and having Userland-patched Linux, SystemD, Bubblewrap
> > > and Podman. My kernel testing suite has developed into  a Silverblue'ish
> > > environment because I needed something like that for testing lockdown
> > > hibernate patches.
> > > 
> > > Here's virsh hosted "tpmdd_amd64.iso" built with "make userland
> > > BOARD=tpmdd_amd64" running the kselftest:
> > > 
> > > 	TAP version 13
> > > 	1..1
> > > 	kselftest: Running tests in userland
> > > 	# timeout set to 45
> > > 	# selftests: userland: test_smoke.sh
> > > 	# TAP version 13
> > > 	# 1..17
> > > 	# ok 1 UserlandUapiTest.test_cell_broadcast_kill
> > > 	# ok 2 UserlandUapiTest.test_cell_lifecycle_exec_and_hot_mount
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 3 UserlandUapiTest.test_clone_flags_and_pidns_ancestry
> > > 	# ok 4 UserlandUapiTest.test_concurrent_bootstrap
> > > 	# ok 5 UserlandUapiTest.test_create_flags
> > > 	# ok 6 UserlandUapiTest.test_get_nsfd
> > > 	# # UserlandUapiTest.test_landlock_namespace_use: Landlock not enabled
> > > 	# ok 7 UserlandUapiTest.test_landlock_namespace_use # SKIP
> > > 	# ok 8 UserlandUapiTest.test_mount_and_fsconfig_validation
> > > 	# ok 9 UserlandUapiTest.test_pivot_root_and_standalone_mntns_hot_mount
> > > 	# ok 10 UserlandUapiTest.test_proc_submount_and_nested_namespaces
> > > 	# ok 11 UserlandUapiTest.test_send_signal_and_kill_on_close
> > > 	# ok 12 UserlandUapiTest.test_setns_owner_vs_foreign
> > > 	# ok 13 UserlandUapiTest.test_share_nsfd
> > > 	# ok 14 UserlandUapiTest.test_unprivileged_without_entering_userns
> > > 	# ok 15 UserlandUapiTest.test_userns_set_idmap
> > > 	# ok 16 UserlandUapiTest.test_userns_set_idmap_delegation
> > > 	# ok 17 UserlandUapiTest.test_wait_poll_and_clone_dead
> > > 	# # 1 skipped test(s) detected. Consider enabling relevant config options to improve coverage.
> > > 	# # Totals: pass:16 fail:0 xfail:0 xpass:0 skip:1 error:0
> > > 	ok 1 selftests: userland: test_smoke.sh
> > > 	# Totals: pass:1 fail:0 xfail:0 xpass:0 skip:0 error:0
> > > 
> > > Yes, I should "CONFIG_LANDLOCK=y". It's the next thing on the list.
> > > 
> > > Generally I plan to make it model based stochastic test with seed
> > > printed at start so that failures can be replayed.
> > > 
> > > I've used model based testing lately very successfully in my Landstrip
> > > stateless parametric agent sandbox (compatible with Anthtropic's policy
> > > format): https://github.com/landstrip/landstrip
> > > 
> > > It feels like right way to go so that the syscall interface can be
> > > actually stressed.
> > 
> > It's also "crypto-ready" architecture. I.e. given that entities are
> > inspired by confidential computing workloads, there's a clean staging
> > phase, and that provides integration points for having cryptograhic
> > measurement, if that is ever wanted. Obviously, that would be still
> > non-trivial problem but architecture is doing best effort on helping
> > to resolve it.
> 
> This could be useful actually in lockdown-hibernate. It could have
> more zeroing host OS state mode as long as boostrap can decrypt
> the container after powering up back from S4.
> 
> Unconsidered idea, and partly off-topic but had to write this down
> as lockdown-hibernate is active review process.
> 
> I.e., possibly in addition to PCR 5 trampoline, it should have
> "container mode".

In container-S4-wakeup the same trampoline would be used but I'm
thinking could you only sign a critical portion of the RAM and
forget rest and wake up rest of the state from a container.

Might be a bad idea but highlights how important it would be for a
container abstraction to be relatively opaque object so that other
things like authentication and power management have also room for
consideration.

I think where the design is going wrong all the time is to consider this
as Linux namespaces feature while container is actually more like "soft
arch" and the feature that I've been doing can be imagined as "soft
kexec".

Br, Jarkko
